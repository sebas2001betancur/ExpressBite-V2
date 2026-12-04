import 'dart:async';

import 'package:express_bites/domain/entities/estado_pedido.dart';
import 'package:express_bites/domain/entities/linea_pedido.dart';
import 'package:express_bites/domain/entities/nuevo_pedido.dart';
import 'package:express_bites/domain/entities/pedido.dart';
import 'package:express_bites/domain/entities/rol.dart';
import 'package:express_bites/domain/entities/usuario.dart';
import 'package:express_bites/domain/repositories/notificador.dart';
import 'package:express_bites/domain/repositories/pedidos_repository.dart';
import 'package:express_bites/domain/usecases/leer_tickets_locales.dart';
import 'package:express_bites/domain/usecases/observar_mis_pedidos.dart';
import 'package:express_bites/domain/usecases/reemplazar_tickets_locales.dart';
import 'package:express_bites/presentation/providers/dependencies_providers.dart';
import 'package:express_bites/presentation/providers/view_models_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes/pedidos_en_memoria.dart';

void main() {
  const usuario = Usuario(uid: 'u1', correo: 'cliente@iue.edu.co', rol: Rol.cliente);
  final anterior = _pedido('old', EstadoPedido.entregado, DateTime(2026, 11, 29));
  final reciente = _pedido('new', EstadoPedido.pendiente, DateTime(2026, 12, 1));

  test('muestra el historial local completo si el servidor devuelve vacío', () async {
    final locales = TicketsEnMemoria();
    await locales.guardar(anterior);
    await locales.guardar(reciente);
    final container = ProviderContainer(overrides: [
      observarMisPedidosProvider.overrideWithValue(ObservarMisPedidos(_PedidosRemotos(Stream.value(const [])))),
      leerTicketsLocalesProvider.overrideWithValue(LeerTicketsLocales(locales)),
      reemplazarTicketsLocalesProvider.overrideWithValue(ReemplazarTicketsLocales(locales)),
      notificadorProvider.overrideWithValue(_Notificador()),
    ]);
    final sub = container.listen(ticketsViewModelProvider(usuario), (a, b) {}, fireImmediately: true);
    addTearDown(() { sub.close(); container.dispose(); });

    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);
    final estado = container.read(ticketsViewModelProvider(usuario));
    expect(estado.historial.map((pedido) => pedido.id), ['new', 'old']);
    expect(estado.ticketActivo?.id, 'new');
    expect(estado.esCopiaLocal, isTrue);
  });

  test('actualiza y persiste el historial cuando llegan pedidos remotos', () async {
    final locales = TicketsEnMemoria();
    await locales.guardar(anterior);
    final controller = StreamController<List<Pedido>>();
    final container = ProviderContainer(overrides: [
      observarMisPedidosProvider.overrideWithValue(ObservarMisPedidos(_PedidosRemotos(controller.stream))),
      leerTicketsLocalesProvider.overrideWithValue(LeerTicketsLocales(locales)),
      reemplazarTicketsLocalesProvider.overrideWithValue(ReemplazarTicketsLocales(locales)),
      notificadorProvider.overrideWithValue(_Notificador()),
    ]);
    final sub = container.listen(ticketsViewModelProvider(usuario), (a, b) {}, fireImmediately: true);
    addTearDown(() async {
      sub.close();
      container.dispose();
      await controller.close();
    });

    await Future<void>.delayed(Duration.zero);
    controller.add([reciente, anterior]);
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);

    final estado = container.read(ticketsViewModelProvider(usuario));
    expect(estado.historial.map((pedido) => pedido.id), ['new', 'old']);
    expect(estado.esCopiaLocal, isFalse);
    expect((await locales.leerTodos(usuario.uid)).length, 2);
  });
}

Pedido _pedido(String id, EstadoPedido estado, DateTime creado) => Pedido(
  id: id,
  claimId: 'EB-${id.toUpperCase().padRight(8, '0')}',
  uid: 'u1',
  correo: 'cliente@iue.edu.co',
  lineas: const [LineaPedido(nombre: 'Cappuccino', precio: 4500, minutosPreparacion: 5)],
  franja: creado.add(const Duration(minutes: 20)),
  estado: estado,
  creadoEn: creado,
);

class _PedidosRemotos implements PedidosRepository {
  _PedidosRemotos(this._stream);
  final Stream<List<Pedido>> _stream;
  @override
  String nuevoId() => 'remote-id';
  @override
  Future<Pedido> crear({required String id, required Usuario usuario, required NuevoPedido nuevo}) => throw UnimplementedError();
  @override
  Stream<List<Pedido>> observarDe(String uid) => _stream;
  @override
  Stream<List<Pedido>> observarEntrantes() => _stream;
  @override
  Future<void> marcarListo(String id) => throw UnimplementedError();
  @override
  Future<void> validarEntrega(String claimId) => throw UnimplementedError();
}

class _Notificador implements Notificador {
  @override
  Future<void> avisar(String titulo, String cuerpo) async {}
}

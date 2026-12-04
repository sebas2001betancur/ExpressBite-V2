import 'package:express_bites/domain/entities/linea_pedido.dart';
import 'package:express_bites/domain/entities/rol.dart';
import 'package:express_bites/domain/entities/usuario.dart';
import 'package:express_bites/domain/entities/pedido.dart';
import 'package:express_bites/domain/entities/nuevo_pedido.dart';
import 'package:express_bites/domain/failures/falla.dart';
import 'package:express_bites/domain/usecases/confirmar_pedido.dart';
import 'package:express_bites/presentation/pedidos/carrito_view_model.dart';
import 'package:express_bites/presentation/providers/dependencies_providers.dart';
import 'package:express_bites/presentation/providers/view_models_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes/pedidos_en_memoria.dart';

class PedidosQueFallaUnaVez extends PedidosEnMemoria {
  final List<String> idsRecibidos = [];
  bool _fallar = true;

  @override
  Future<Pedido> crear({
    required String id,
    required Usuario usuario,
    required NuevoPedido nuevo,
  }) async {
    idsRecibidos.add(id);
    if (_fallar) {
      _fallar = false;
      throw const Falla('sin-conexion');
    }
    return super.crear(id: id, usuario: usuario, nuevo: nuevo);
  }
}

void main() {
  const usuario = Usuario(uid: 'u1', correo: 'a@b.co', rol: Rol.cliente);
  const cafe = LineaPedido(nombre: 'Café', precio: 3500, minutosPreparacion: 3);

  late PedidosEnMemoria pedidos;
  late TicketsEnMemoria tickets;
  late ProviderContainer container;
  late ProviderSubscription<CarritoEstado> suscripcion;

  DateTime manana() {
    final hoy = DateTime.now();
    return DateTime(hoy.year, hoy.month, hoy.day + 1, 12);
  }

  CarritoViewModel vm() =>
      container.read(carritoViewModelProvider(usuario).notifier);
  CarritoEstado estado() =>
      container.read(carritoViewModelProvider(usuario));

  setUp(() {
    pedidos = PedidosEnMemoria();
    tickets = TicketsEnMemoria();
    container = ProviderContainer(overrides: [
      confirmarPedidoProvider.overrideWithValue(ConfirmarPedido(pedidos, tickets)),
    ]);
    suscripcion = container.listen(
      carritoViewModelProvider(usuario),
      (anterior, siguiente) {},
      fireImmediately: true,
    );
  });

  tearDown(() {
    suscripcion.close();
    container.dispose();
  });

  test('suma el total y permite cambiar cantidades', () {
    vm()..agregar(cafe)..agregar(cafe);
    expect(estado().total, 7000);
    expect(estado().cantidad, 2);
    vm().cambiarCantidad(0, 1);
    expect(estado().total, 10500);
    expect(estado().cantidad, 3);
    vm().cambiarCantidad(0, -1);
    expect(estado().total, 7000);
    vm().quitar(0);
    expect(estado().cantidad, 1);
  });

  test('no confirma sin franja de recogida', () async {
    vm().agregar(cafe);
    expect(await vm().confirmar(), isNull);
    expect(estado().error, 'Elige una franja de recogida');
    expect(pedidos.creados, isEmpty);
  });

  test('no confirma con el carrito vacío', () async {
    vm().elegirFranja(manana());
    expect(await vm().confirmar(), isNull);
    expect(estado().error, 'Tu carrito está vacío');
  });

  test('reutiliza el mismo ID al reintentar una confirmación fallida', () async {
    final repositorio = PedidosQueFallaUnaVez();
    final ticketsLocales = TicketsEnMemoria();
    final containerPrueba = ProviderContainer(overrides: [
      confirmarPedidoProvider.overrideWithValue(ConfirmarPedido(repositorio, ticketsLocales)),
    ]);
    final sub = containerPrueba.listen(
      carritoViewModelProvider(usuario),
      (anterior, siguiente) {},
      fireImmediately: true,
    );
    addTearDown(() {
      sub.close();
      containerPrueba.dispose();
    });
    final carrito = containerPrueba.read(carritoViewModelProvider(usuario).notifier);
    carrito..agregar(cafe)..elegirFranja(manana());
    expect(await carrito.confirmar(), isNull);
    final confirmado = await carrito.confirmar();
    expect(confirmado, isNotNull);
    expect(repositorio.idsRecibidos, ['id0', 'id0']);
    expect(repositorio.creados, hasLength(1));
    expect(ticketsLocales.guardados['u1']?.id, 'id0');
  });

  test('confirma, guarda el ticket local y vacía el carrito', () async {
    vm()..agregar(cafe)..elegirFranja(manana());
    final pedido = await vm().confirmar();
    expect(pedido, isNotNull);
    expect(pedidos.creados, hasLength(1));
    expect(tickets.guardados['u1']?.claimId, pedido!.claimId);
    expect(estado().cantidad, 0);
    expect(estado().franja, isNull);
  });
}

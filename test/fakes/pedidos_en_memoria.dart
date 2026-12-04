import 'package:express_bites/domain/entities/estado_pedido.dart';
import 'package:express_bites/domain/entities/nuevo_pedido.dart';
import 'package:express_bites/domain/entities/pedido.dart';
import 'package:express_bites/domain/entities/usuario.dart';
import 'package:express_bites/domain/repositories/notificador.dart';
import 'package:express_bites/domain/repositories/pedidos_repository.dart';
import 'package:express_bites/domain/repositories/ticket_local_repository.dart';

class PedidosEnMemoria implements PedidosRepository {
  final List<Pedido> creados = [];
  int _siguienteId = 0;

  @override
  String nuevoId() => 'id${_siguienteId++}';

  @override
  Future<Pedido> crear({
    required String id,
    required Usuario usuario,
    required NuevoPedido nuevo,
  }) async {
    final pedido = Pedido(
      id: id,
      claimId: 'EB-${id.toUpperCase().padRight(8, '0')}',
      uid: usuario.uid,
      correo: usuario.correo,
      lineas: nuevo.lineas,
      franja: nuevo.franja,
      estado: EstadoPedido.pendiente,
      creadoEn: DateTime.now(),
    );
    creados.add(pedido);
    return pedido;
  }

  @override
  Stream<List<Pedido>> observarDe(String uid) => Stream.value(creados);

  @override
  Stream<List<Pedido>> observarEntrantes() => Stream.value(creados);

  @override
  Future<void> marcarListo(String id) async {}

  @override
  Future<void> validarEntrega(String claimId) async {}
}

class TicketsEnMemoria implements TicketLocalRepository {
  final Map<String, Pedido> guardados = {};
  final Map<String, List<Pedido>> historialGuardado = {};

  @override
  Future<void> guardar(Pedido pedido) async {
    guardados[pedido.uid] = pedido;
    final lista = historialGuardado.putIfAbsent(pedido.uid, () => []);
    lista.removeWhere((elemento) => elemento.id == pedido.id);
    lista.add(pedido);
  }

  @override
  Future<Pedido?> leerUltimo(String uid) async => guardados[uid];

  @override
  Future<List<Pedido>> leerTodos(String uid) async =>
      List.unmodifiable([...?historialGuardado[uid]]);

  @override
  Future<void> reemplazarTodos(String uid, List<Pedido> pedidos) async {
    historialGuardado[uid] = [...pedidos];
    final ordenados = [...pedidos]
      ..sort((a, b) => b.creadoEn.compareTo(a.creadoEn));
    if (ordenados.isEmpty) {
      guardados.remove(uid);
    } else {
      guardados[uid] = ordenados.first;
    }
  }
}

class NotificadorEspia implements Notificador {
  final List<String> titulos = [];

  @override
  Future<void> avisar(String titulo, String cuerpo) async => titulos.add(titulo);
}

class TicketsQueFallan implements TicketLocalRepository {
  @override
  Future<void> guardar(Pedido pedido) async => throw StateError('disco lleno');

  @override
  Future<Pedido?> leerUltimo(String uid) async => null;

  @override
  Future<List<Pedido>> leerTodos(String uid) async => const [];

  @override
  Future<void> reemplazarTodos(String uid, List<Pedido> pedidos) async =>
      throw StateError('disco lleno');
}

class NotificadorQueFalla implements Notificador {
  @override
  Future<void> avisar(String titulo, String cuerpo) async {
    throw StateError('sin permiso de notificaciones');
  }
}

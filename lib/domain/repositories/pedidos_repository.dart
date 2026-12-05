import 'package:express_bites/domain/entities/nuevo_pedido.dart';
import 'package:express_bites/domain/entities/pedido.dart';
import 'package:express_bites/domain/entities/usuario.dart';

abstract interface class PedidosRepository {
  /// Reserva un ID antes de intentar guardar, para reutilizarlo si hay reintento.
  String nuevoId();

  Future<Pedido> crear({
    required String id,
    required Usuario usuario,
    required NuevoPedido nuevo,
  });

  Stream<List<Pedido>> observarDe(String uid);

  /// Pedidos pendientes o listos, para el personal de barra.
  Stream<List<Pedido>> observarEntrantes();

  Future<void> marcarListo(String id);

  /// RN-05: solo se entrega un pedido cuyo Claim ID existe entre los entrantes.
  Future<void> validarEntrega(String claimId);
}

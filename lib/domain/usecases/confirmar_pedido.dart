import 'package:express_bites/domain/entities/nuevo_pedido.dart';
import 'package:express_bites/domain/entities/pedido.dart';
import 'package:express_bites/domain/entities/usuario.dart';
import 'package:express_bites/domain/repositories/pedidos_repository.dart';
import 'package:express_bites/domain/repositories/ticket_local_repository.dart';

/// Confirma la orden en la nube y guarda una copia local del ticket para uso
/// offline. El aviso al cliente se produce cuando el personal marca el pedido
/// como listo, igual que en el flujo de V1.
/**class ConfirmarPedido {
  const ConfirmarPedido(this._pedidos, this._tickets);

  final PedidosRepository _pedidos;
  final TicketLocalRepository _tickets;

  String nuevoId() => _pedidos.nuevoId();

  Future<Pedido> call(
    Usuario usuario,
    NuevoPedido nuevo, {
    String? id,
  }) async {
  
    final pedido = await _pedidos.crear(
      id: id ?? nuevoId(),
      usuario: usuario,
      nuevo: nuevo,
    );
    try {
      await _tickets.guardar(pedido);
    } catch (_) {
      // No se pierde un pedido confirmado porque falle la copia local.
    }
    return pedido;
  }
}
*/

import 'package:express_bites/domain/entities/linea_pedido.dart';
import 'package:express_bites/domain/failures/falla.dart';

/// Pedido preparado para persistencia.
///
/// Reglas funcionales alineadas con V1: no se permite un carrito vacío y la
/// recogida debe quedar al menos 15 minutos después de la hora de confirmación.
/**class NuevoPedido {
  NuevoPedido({
    required List<LineaPedido> lineas,
    required this.franja,
    DateTime? ahora,
  }) : lineas = List.unmodifiable(lineas) {
    final momento = ahora ?? DateTime.now();

    if (this.lineas.isEmpty) throw const Falla('carrito-vacio');
    if (franja.isBefore(momento.add(const Duration(minutes: 15)))) {
      throw const Falla('franja-invalida');
    }
  }

  final List<LineaPedido> lineas;
  final DateTime franja;

  double get total => lineas.fold(0, (suma, linea) => suma + linea.subtotal);
}
**/

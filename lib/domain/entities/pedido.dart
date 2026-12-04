import 'package:express_bites/domain/entities/estado_pedido.dart';
import 'package:express_bites/domain/entities/linea_pedido.dart';

/**class Pedido {
  const Pedido({
    required this.id,
    required this.claimId,
    required this.uid,
    required this.correo,
    required this.lineas,
    required this.franja,
    required this.estado,
    required this.creadoEn,
    this.pendiente = false,
  });

  final String id;

  /// Identificador corto que el cliente muestra en el mostrador (RN-05).
  final String claimId;
  final String uid;
  final String correo;
  final List<LineaPedido> lineas;
  final DateTime franja;
  final EstadoPedido estado;
  final DateTime creadoEn;

  /// `true` si se guardó en el teléfono y el servidor aún no lo confirma.
  final bool pendiente;

  double get total => lineas.fold(0, (suma, linea) => suma + linea.subtotal);

  Pedido copyWith({EstadoPedido? estado, bool? pendiente}) {
    return Pedido(
      id: id,
      claimId: claimId,
      uid: uid,
      correo: correo,
      lineas: lineas,
      franja: franja,
      estado: estado ?? this.estado,
      creadoEn: creadoEn,
      pendiente: pendiente ?? this.pendiente,
    );
  }
}
**/

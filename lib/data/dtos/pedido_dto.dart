import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:express_bites/domain/entities/estado_pedido.dart';
import 'package:express_bites/domain/entities/linea_pedido.dart';
import 'package:express_bites/domain/entities/pedido.dart';

/// Adaptador entre Firestore, SQLite (JSON) y las entidades del dominio.
/// Los campos de personalización son opcionales al leer para conservar
/// compatibilidad con pedidos guardados por versiones anteriores de V2.
class PedidoDto {
  const PedidoDto._();

  static Pedido desdeFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final datos = doc.data();
    if (datos == null) throw const FormatException('Documento vacío.');

    final franja = datos['franja'];
    final creado = datos['creadoEn'];
    final lineas = datos['lineas'];
    if (franja is! Timestamp || lineas is! List) {
      throw const FormatException('Pedido con formato inesperado.');
    }

    return Pedido(
      id: doc.id,
      claimId: _texto(datos['claimId'], 'claimId'),
      uid: _texto(datos['uid'], 'uid'),
      correo: _texto(datos['correo'] ?? '-', 'correo'),
      lineas: [for (final linea in lineas) _lineaDesdeMapa(linea)],
      franja: franja.toDate(),
      estado: EstadoPedido.desdeTexto(datos['estado'] as String?),
      creadoEn: creado is Timestamp ? creado.toDate() : DateTime.now(),
      pendiente: doc.metadata.hasPendingWrites,
    );
  }

  static Map<String, Object?> aMapaFirestore(Pedido pedido) => {
    'claimId': pedido.claimId,
    'uid': pedido.uid,
    'correo': pedido.correo,
    'lineas': [for (final linea in pedido.lineas) _lineaAMapa(linea)],
    'total': pedido.total,
    'franja': Timestamp.fromDate(pedido.franja),
    'estado': pedido.estado.name,
    'creadoEn': Timestamp.fromDate(pedido.creadoEn),
  };

  static Pedido desdeJson(Map<String, Object?> json) {
    final lineas = json['lineas'];
    if (lineas is! List) throw const FormatException('Ticket sin líneas.');

    return Pedido(
      id: _texto(json['id'], 'id'),
      claimId: _texto(json['claimId'], 'claimId'),
      uid: _texto(json['uid'], 'uid'),
      correo: _texto(json['correo'] ?? '-', 'correo'),
      lineas: [for (final linea in lineas) _lineaDesdeMapa(linea)],
      franja: DateTime.parse(_texto(json['franja'], 'franja')),
      estado: EstadoPedido.desdeTexto(json['estado'] as String?),
      creadoEn: DateTime.parse(_texto(json['creadoEn'], 'creadoEn')),
      pendiente: json['pendiente'] == true,
    );
  }

  static Map<String, Object?> aJson(Pedido pedido) => {
    'id': pedido.id,
    'claimId': pedido.claimId,
    'uid': pedido.uid,
    'correo': pedido.correo,
    'lineas': [for (final linea in pedido.lineas) _lineaAMapa(linea)],
    'franja': pedido.franja.toIso8601String(),
    'estado': pedido.estado.name,
    'creadoEn': pedido.creadoEn.toIso8601String(),
    'pendiente': pedido.pendiente,
  };

  static LineaPedido _lineaDesdeMapa(Object? valor) {
    if (valor is! Map) throw const FormatException('Línea inválida.');
    final precio = valor['precio'];
    final minutos = valor['minutos'];
    final cantidad = valor['cantidad'];
    if (precio is! num ||
        minutos is! num ||
        (cantidad != null && cantidad is! num)) {
      throw const FormatException('Línea con números inválidos.');
    }
    final extras = valor['extras'];
    return LineaPedido(
      nombre: _texto(valor['nombre'], 'nombre'),
      precio: precio.toDouble(),
      minutosPreparacion: minutos.toInt(),
      productoId: valor['productoId'] is String
          ? valor['productoId'] as String
          : '',
      tamano: valor['tamano'] is String ? valor['tamano'] as String : '',
      leche: valor['leche'] is String ? valor['leche'] as String : null,
      extras: extras is List
          ? extras.whereType<String>().toList(growable: false)
          : const [],
      notas: valor['notas'] is String ? valor['notas'] as String : '',
      cantidad: cantidad == null ? 1 : (cantidad as num).toInt(),
    );
  }

  static Map<String, Object?> _lineaAMapa(LineaPedido linea) => {
    'nombre': linea.nombre,
    'precio': linea.precio,
    'minutos': linea.minutosPreparacion,
    'productoId': linea.productoId,
    'tamano': linea.tamano,
    'leche': linea.leche,
    'extras': linea.extras,
    'notas': linea.notas,
    'cantidad': linea.cantidad,
  };

  static String _texto(Object? valor, String campo) {
    if (valor is String && valor.isNotEmpty) return valor;
    throw FormatException('El campo "$campo" no contiene texto válido.');
  }
}

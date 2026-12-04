import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:express_bites/domain/entities/producto.dart';

/// DTO: traduce los formatos externos a una única entidad de dominio.
///
/// El DTO es parte de Data. El dominio nunca recibe documentos Firestore ni
/// filas SQLite.
/**class ProductoDto {
  const ProductoDto({
    required this.id,
    required this.nombre,
    required this.categoria,
    required this.precio,
    required this.minutosPreparacion,
    required this.disponible,
    this.pendiente = false,
  });

  factory ProductoDto.desdeFirestore(
    QueryDocumentSnapshot<Map<String, dynamic>> documento,
  ) {
    final datos = documento.data();
    return ProductoDto(
      id: documento.id,
      nombre: _texto(datos['nombre'], 'nombre'),
      categoria: _texto(datos['categoria'] ?? 'Sin categoría', 'categoria'),
      precio: _numero(datos['precio'], 'precio'),
      minutosPreparacion: _entero(
        datos['minutosPreparacion'] ?? 0,
        'minutosPreparacion',
      ),
      disponible: datos['disponible'] is bool
          ? datos['disponible'] as bool
          : true,
      pendiente: documento.metadata.hasPendingWrites,
    );
  }

  factory ProductoDto.desdeFila(Map<String, Object?> fila) {
    final id = fila['id'];
    if (id is! int) {
      throw const FormatException('El id local debe ser entero.');
    }

    final disponible = fila['disponible'];
    return ProductoDto(
      id: id.toString(),
      nombre: _texto(fila['nombre'], 'nombre'),
      categoria: _texto(fila['categoria'] ?? 'Sin categoría', 'categoria'),
      precio: _numero(fila['precio'], 'precio'),
      minutosPreparacion: _entero(
        fila['minutos_preparacion'] ?? 0,
        'minutos_preparacion',
      ),
      disponible: disponible == true || disponible == 1,
      pendiente: false,
    );
  }

  final String id;
  final String nombre;
  final String categoria;
  final double precio;
  final int minutosPreparacion;
  final bool disponible;
  final bool pendiente;

  Producto aEntidad() {
    return Producto(
      id: id,
      nombre: nombre,
      categoria: categoria,
      precio: precio,
      minutosPreparacion: minutosPreparacion,
      disponible: disponible,
      pendiente: pendiente,
    );
  }

  /// Convierte la entidad de dominio al esquema estable de Firestore.
  /// No se guardan campos locales como `pendiente`.
  static Map<String, Object?> aFirestore(Producto producto) => {
    'nombre': producto.nombre,
    'categoria': producto.categoria,
    'precio': producto.precio,
    'minutosPreparacion': producto.minutosPreparacion,
    'disponible': producto.disponible,
  };

  static String _texto(Object? valor, String campo) {
    if (valor is String && valor.trim().isNotEmpty) return valor.trim();
    throw FormatException('El campo "$campo" no contiene texto válido.');
  }

  static double _numero(Object? valor, String campo) {
    if (valor is num && valor.isFinite) return valor.toDouble();
    throw FormatException('El campo "$campo" no contiene un número válido.');
  }

  static int _entero(Object? valor, String campo) {
    if (valor is int) return valor;
    if (valor is num && valor.isFinite && valor == valor.round()) {
      return valor.toInt();
    }
    throw FormatException('El campo "$campo" no contiene un entero válido.');
  }
}**/

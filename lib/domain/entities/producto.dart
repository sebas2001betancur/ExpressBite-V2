/// Entidad de dominio que representa un producto del catálogo de ExpressBites.
///
/// No depende de Flutter, Firebase, SQLite ni de detalles de persistencia.
/**class Producto {
  const Producto({
    required this.id,
    required this.nombre,
    required this.categoria,
    required this.precio,
    required this.minutosPreparacion,
    this.disponible = true,
    this.pendiente = false,
  });

  /// Identificador común a todas las fuentes de datos.
  /// Firestore usa identificadores de texto; SQLite se adapta en el DTO.
  final String id;
  final String nombre;
  final String categoria;
  final double precio;
  final int minutosPreparacion;
  final bool disponible;

  /// Indica que Firestore conserva una escritura pendiente de sincronización.
  /// La fuente SQLite siempre entrega este valor en false.
  final bool pendiente;

  Producto copyWith({
    String? id,
    String? nombre,
    String? categoria,
    double? precio,
    int? minutosPreparacion,
    bool? disponible,
    bool? pendiente,
  }) {
    return Producto(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      categoria: categoria ?? this.categoria,
      precio: precio ?? this.precio,
      minutosPreparacion: minutosPreparacion ?? this.minutosPreparacion,
      disponible: disponible ?? this.disponible,
      pendiente: pendiente ?? this.pendiente,
    );
  }
}
**/

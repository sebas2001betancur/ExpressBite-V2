/// Una línea de pedido personalizada.
///
/// La estructura técnica de V2 conserva los datos de configuración de V1 sin
/// depender de widgets. `precio` es el precio unitario; `subtotal` contempla
/// la cantidad seleccionada en el carrito.
/**class LineaPedido {
  const LineaPedido({
    required this.nombre,
    required this.precio,
    required this.minutosPreparacion,
    this.productoId = '',
    this.tamano = '',
    this.leche,
    this.extras = const [],
    this.notas = '',
    this.cantidad = 1,
  });

  final String nombre;
  final double precio;
  final int minutosPreparacion;
  final String productoId;
  final String tamano;
  final String? leche;
  final List<String> extras;
  final String notas;
  final int cantidad;

  double get subtotal => precio * cantidad;

  String get descripcion => [
    if (tamano.isNotEmpty) tamano,
    if (leche != null && leche!.isNotEmpty) 'leche $leche',
    ...extras,
  ].join(', ');

  LineaPedido conCantidad(int nuevaCantidad) => LineaPedido(
    nombre: nombre,
    precio: precio,
    minutosPreparacion: minutosPreparacion,
    productoId: productoId,
    tamano: tamano,
    leche: leche,
    extras: List.unmodifiable(extras),
    notas: notas,
    cantidad: nuevaCantidad,
  );
}
**/

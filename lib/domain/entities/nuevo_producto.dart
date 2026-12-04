import 'package:express_bites/domain/failures/falla.dart';

/// Datos validados para registrar un producto nuevo.
///
/// La regla de negocio vive en el dominio, no en un formulario ni en SQLite.
/**class NuevoProducto {
  NuevoProducto({
    required String nombre,
    required String categoria,
    required this.precio,
    required this.minutosPreparacion,
  }) : nombre = nombre.trim(),
       categoria = categoria.trim() {
    if (this.nombre.isEmpty ||
        this.categoria.isEmpty ||
        !precio.isFinite ||
        precio <= 0 ||
        minutosPreparacion < 0) {
      throw const Falla('datos-invalidos');
    }
  }

  final String nombre;
  final String categoria;
  final double precio;
  final int minutosPreparacion;
}
**/

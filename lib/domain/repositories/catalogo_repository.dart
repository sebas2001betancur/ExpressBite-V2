import 'package:express_bites/domain/entities/nuevo_producto.dart';
import 'package:express_bites/domain/entities/producto.dart';

/// Contrato que deben cumplir las fuentes de datos del catálogo.
///
/// El dominio define lo que necesita. Firestore, SQLite y las fuentes falsas
/// de pruebas implementan este contrato sin modificar los casos de uso.
/**abstract interface class CatalogoRepository {
  Stream<List<Producto>> observar();

  Future<void> agregar(NuevoProducto nuevo);

  /// Carga el menú de ejemplo con IDs fijos para que repetir la acción no duplique productos.
  Future<void> cargarMenuInicial(List<Producto> productos);

  Future<void> cambiarDisponibilidad(String id, bool disponible);

  Future<void> eliminar(String id);
}
**/

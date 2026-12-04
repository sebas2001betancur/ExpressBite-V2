import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:express_bites/data/dtos/producto_dto.dart';
import 'package:express_bites/domain/entities/nuevo_producto.dart';
import 'package:express_bites/domain/entities/producto.dart';
import 'package:express_bites/domain/failures/falla.dart';
import 'package:express_bites/domain/repositories/catalogo_repository.dart';

/// Adaptador remoto de [CatalogoRepository] mediante Cloud Firestore.
///
/// La colección esperada se llama `productos`. Los documentos usan los campos
/// nombre, categoria, precio, minutosPreparacion y disponible.

/*class FirestoreCatalogoRepository implements CatalogoRepository {
  FirestoreCatalogoRepository(FirebaseFirestore firestore)
    : _firestore = firestore,
      _coleccion = firestore.collection('productos');

  final FirebaseFirestore _firestore;
  final CollectionReference<Map<String, dynamic>> _coleccion;

  @override
  Stream<List<Producto>> observar() async* {
    try {
      await for (final snapshot in _coleccion.snapshots(
        includeMetadataChanges: true,
      )) {
        final productos = [
          for (final documento in snapshot.docs)
            ProductoDto.desdeFirestore(documento).aEntidad(),
        ];
        // No ordenar alfabéticamente: V1 conserva el orden de los documentos.
        yield List.unmodifiable(productos);
      }
    } on FirebaseException catch (error) {
      throw Falla(error.code);
    } on FormatException {
      throw const Falla('datos-corruptos');
    }
  }

  @override
  Future<void> agregar(NuevoProducto nuevo) {
    return _proteger(() async {
      await _coleccion.add({
        'nombre': nuevo.nombre,
        'categoria': nuevo.categoria,
        'precio': nuevo.precio,
        'minutosPreparacion': nuevo.minutosPreparacion,
        'disponible': true,
      });
    });
  }

  @override
  Future<void> cargarMenuInicial(List<Producto> productos) {
    return _proteger(() async {
      final lote = _firestore.batch();
      for (final producto in productos) {
        lote.set(
          _coleccion.doc(producto.id),
          ProductoDto.aFirestore(producto),
        );
      }
      await lote.commit();
    });
  }

  @override
  Future<void> cambiarDisponibilidad(String id, bool disponible) {
    return _proteger(
      () => _coleccion.doc(id).update({'disponible': disponible}),
    );
  }

  @override
  Future<void> eliminar(String id) {
    return _proteger(() => _coleccion.doc(id).delete());
  }

  Future<void> _proteger(Future<void> Function() accion) async {
    try {
      await accion();
    } on FirebaseException catch (error) {
      throw Falla(error.code);
    }
  }
}*/

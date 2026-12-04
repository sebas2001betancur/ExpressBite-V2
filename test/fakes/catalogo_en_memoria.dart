import 'dart:async';

import 'package:express_bites/domain/entities/nuevo_producto.dart';
import 'package:express_bites/domain/entities/producto.dart';
import 'package:express_bites/domain/repositories/catalogo_repository.dart';

/// Fuente falsa para las pruebas: implementa exactamente el mismo contrato
/// que SQLite y Firestore, sin abrir una base ni iniciar Firebase.
class CatalogoEnMemoria implements CatalogoRepository {
  CatalogoEnMemoria({List<Producto> inicial = const []})
    : _productos = List<Producto>.of(inicial) {
    _siguienteId = _productos.length + 1;
  }

  final List<Producto> _productos;
  final StreamController<void> _cambios = StreamController<void>.broadcast();
  late int _siguienteId;

  @override
  Stream<List<Producto>> observar() async* {
    final cambiosLocales = StreamController<void>();
    final suscripcion = _cambios.stream.listen(
      (_) => cambiosLocales.add(null),
      onError: (Object error, StackTrace stackTrace) {
        cambiosLocales.addError(error, stackTrace);
      },
    );

    try {
      yield List.unmodifiable(_productos);
      await for (final _ in cambiosLocales.stream) {
        yield List.unmodifiable(_productos);
      }
    } finally {
      await suscripcion.cancel();
      await cambiosLocales.close();
    }
  }

  @override
  Future<void> agregar(NuevoProducto nuevo) async {
    _productos.add(
      Producto(
        id: '${_siguienteId++}',
        nombre: nuevo.nombre,
        categoria: nuevo.categoria,
        precio: nuevo.precio,
        minutosPreparacion: nuevo.minutosPreparacion,
      ),
    );
    _notificar();
  }

  @override
  Future<void> cargarMenuInicial(List<Producto> productos) async {
    _productos
      ..clear()
      ..addAll(productos);
    _notificar();
  }

  @override
  Future<void> cambiarDisponibilidad(String id, bool disponible) async {
    final indice = _productos.indexWhere((producto) => producto.id == id);
    if (indice < 0) throw StateError('Producto inexistente: $id');
    _productos[indice] = _productos[indice].copyWith(disponible: disponible);
    _notificar();
  }

  @override
  Future<void> eliminar(String id) async {
    _productos.removeWhere((producto) => producto.id == id);
    _notificar();
  }

  void emitirError(Object error) => _cambios.addError(error);

  void _notificar() {
    if (!_cambios.isClosed) _cambios.add(null);
  }

  Future<void> cerrar() => _cambios.close();
}

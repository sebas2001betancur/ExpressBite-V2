import 'package:express_bites/data/local/catalogo_cache.dart';
import 'package:express_bites/domain/entities/nuevo_producto.dart';
import 'package:express_bites/domain/entities/producto.dart';
import 'package:express_bites/domain/failures/falla.dart';
import 'package:express_bites/domain/repositories/catalogo_repository.dart';

/// Catálogo remoto con copia local: muestra primero lo último guardado, se
/// actualiza con la nube y, si la nube falla, sigue mostrando la copia.
/// La copia es una ayuda: si SQLite falla, la nube sigue funcionando.
/**class CatalogoSincronizado implements CatalogoRepository {
  factory CatalogoSincronizado({
    required CatalogoRepository remoto,
    required CatalogoCache cache,
  }) {
    return CatalogoSincronizado._(remoto, cache);
  }

  CatalogoSincronizado._(this._remoto, this._cache);

  final CatalogoRepository _remoto;
  final CatalogoCache _cache;

  @override
  Stream<List<Producto>> observar() async* {
    var hayDatos = false;

    try {
      final guardado = await _cache.leer();
      if (guardado.isNotEmpty) {
        hayDatos = true;
        yield guardado;
      }
    } on Falla {
      // Sin copia utilizable: se intenta directamente con la nube.
    }

    try {
      await for (final lista in _remoto.observar()) {
        hayDatos = true;
        try {
          await _cache.reemplazar(lista);
        } on Falla {
          // No poder guardar la copia no impide mostrar lo que llegó.
        }
        yield lista;
      }
    } on Falla {
      // Con copia local el usuario sigue trabajando; sin ella, se informa.
      if (!hayDatos) rethrow;
    }
  }

  @override
  Future<void> agregar(NuevoProducto nuevo) => _remoto.agregar(nuevo);

  @override
  Future<void> cargarMenuInicial(List<Producto> productos) {
    return _remoto.cargarMenuInicial(productos);
  }

  @override
  Future<void> cambiarDisponibilidad(String id, bool disponible) {
    return _remoto.cambiarDisponibilidad(id, disponible);
  }

  @override
  Future<void> eliminar(String id) => _remoto.eliminar(id);
}**/

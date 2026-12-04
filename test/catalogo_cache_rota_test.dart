import 'package:express_bites/data/local/catalogo_cache.dart';
import 'package:express_bites/data/local/catalogo_sincronizado.dart';
import 'package:express_bites/domain/entities/nuevo_producto.dart';
import 'package:express_bites/domain/entities/producto.dart';
import 'package:express_bites/domain/failures/falla.dart';
import 'package:express_bites/domain/repositories/catalogo_repository.dart';
import 'package:flutter_test/flutter_test.dart';

class _CacheRota implements CatalogoCache {
  @override
  Future<List<Producto>> leer() async => throw const Falla('base-local');

  @override
  Future<void> reemplazar(List<Producto> productos) async {
    throw const Falla('base-local');
  }
}

class _RemotoOk implements CatalogoRepository {
  @override
  Stream<List<Producto>> observar() async* {
    yield const [
      Producto(
        id: 'b',
        nombre: 'Té',
        categoria: 'Bebidas',
        precio: 2500,
        minutosPreparacion: 2,
      ),
    ];
  }

  @override
  Future<void> agregar(NuevoProducto nuevo) async {}

  @override
  Future<void> cargarMenuInicial(List<Producto> productos) async {}

  @override
  Future<void> cambiarDisponibilidad(String id, bool disponible) async {}

  @override
  Future<void> eliminar(String id) async {}
}

void main() {
  test('si SQLite falla al leer y al guardar, la nube sigue funcionando',
      () async {
    final repo = CatalogoSincronizado(remoto: _RemotoOk(), cache: _CacheRota());

    final emisiones = await repo.observar().toList();

    expect(emisiones, hasLength(1));
    expect(emisiones.first.single.nombre, 'Té');
  });
}

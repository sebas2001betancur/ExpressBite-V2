import 'package:express_bites/data/local/catalogo_cache.dart';
import 'package:express_bites/data/local/catalogo_sincronizado.dart';
import 'package:express_bites/domain/entities/nuevo_producto.dart';
import 'package:express_bites/domain/entities/producto.dart';
import 'package:express_bites/domain/failures/falla.dart';
import 'package:express_bites/domain/repositories/catalogo_repository.dart';
import 'package:flutter_test/flutter_test.dart';

class _CacheEnMemoria implements CatalogoCache {
  _CacheEnMemoria([this.datos = const []]);

  List<Producto> datos;

  @override
  Future<List<Producto>> leer() async => datos;

  @override
  Future<void> reemplazar(List<Producto> productos) async => datos = productos;
}

class _Remoto implements CatalogoRepository {
  _Remoto({this.lista, this.falla});

  final List<Producto>? lista;
  final Falla? falla;

  @override
  Stream<List<Producto>> observar() async* {
    if (falla != null) throw falla!;
    yield lista!;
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
  const viejo = Producto(
    id: 'a',
    nombre: 'Café',
    categoria: 'Bebidas',
    precio: 3000,
    minutosPreparacion: 3,
  );
  const nuevo = Producto(
    id: 'b',
    nombre: 'Té',
    categoria: 'Bebidas',
    precio: 2500,
    minutosPreparacion: 2,
  );

  test('emite primero la copia local y luego lo remoto, y actualiza la copia',
      () async {
    final cache = _CacheEnMemoria([viejo]);
    final repo = CatalogoSincronizado(
      remoto: _Remoto(lista: [nuevo]),
      cache: cache,
    );

    final emisiones = await repo.observar().toList();

    expect(emisiones, [
      [viejo],
      [nuevo],
    ]);
    expect(cache.datos, [nuevo]);
  });

  test('si la nube falla y hay copia, sigue mostrando la copia', () async {
    final repo = CatalogoSincronizado(
      remoto: _Remoto(falla: const Falla('unavailable')),
      cache: _CacheEnMemoria([viejo]),
    );

    expect(await repo.observar().toList(), [
      [viejo],
    ]);
  });

  test('si la nube falla y no hay copia, informa la falla', () async {
    final repo = CatalogoSincronizado(
      remoto: _Remoto(falla: const Falla('unavailable')),
      cache: _CacheEnMemoria(),
    );

    await expectLater(repo.observar().toList(), throwsA(isA<Falla>()));
  });
}

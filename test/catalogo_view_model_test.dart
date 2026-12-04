import 'package:express_bites/domain/entities/producto.dart';
import 'package:express_bites/domain/failures/falla.dart';
import 'package:express_bites/domain/usecases/cambiar_disponibilidad.dart';
import 'package:express_bites/domain/usecases/cargar_menu_inicial.dart';
import 'package:express_bites/domain/usecases/observar_catalogo.dart';
import 'package:express_bites/presentation/catalogo/catalogo_view_model.dart';
import 'package:express_bites/presentation/providers/dependencies_providers.dart';
import 'package:express_bites/presentation/providers/view_models_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes/catalogo_en_memoria.dart';

const _productosIniciales = [
  Producto(
    id: '1',
    nombre: 'Café Americano',
    categoria: 'Bebidas calientes',
    precio: 3500,
    minutosPreparacion: 3,
  ),
  Producto(
    id: '2',
    nombre: 'Croissant',
    categoria: 'Repostería',
    precio: 3000,
    minutosPreparacion: 2,
  ),
];

Future<void> _esperarEventos() async {
  await Future<void>.delayed(Duration.zero);
  await Future<void>.delayed(Duration.zero);
}

void main() {
  late CatalogoEnMemoria repositorio;
  late ProviderContainer container;
  late ProviderSubscription<CatalogoEstado> suscripcion;

  setUp(() {
    repositorio = CatalogoEnMemoria(inicial: _productosIniciales);
    container = ProviderContainer(overrides: [
      observarCatalogoProvider.overrideWithValue(ObservarCatalogo(repositorio)),
      cambiarDisponibilidadProvider.overrideWithValue(CambiarDisponibilidad(repositorio)),
      cargarMenuInicialProvider.overrideWithValue(CargarMenuInicial(repositorio)),
    ]);
    suscripcion = container.listen(
      catalogoViewModelProvider,
      (anterior, siguiente) {},
      fireImmediately: true,
    );
  });

  tearDown(() async {
    suscripcion.close();
    container.dispose();
    await repositorio.cerrar();
  });

  test('carga productos a través del caso de uso', () async {
    expect(container.read(catalogoViewModelProvider).cargando, isTrue);
    await _esperarEventos();
    final estado = container.read(catalogoViewModelProvider);
    expect(estado.cargando, isFalse);
    expect(estado.productos, hasLength(2));
    expect(estado.productos!.first.nombre, 'Café Americano');
  });

  test('filtra por categoría sin modificar la lista original', () async {
    await _esperarEventos();
    container.read(catalogoViewModelProvider.notifier)
      .seleccionarCategoria('Repostería');
    final estado = container.read(catalogoViewModelProvider);
    expect(estado.productosFiltrados, hasLength(1));
    expect(estado.productosFiltrados.single.nombre, 'Croissant');
    expect(estado.productos, hasLength(2));
  });

  test('carga el menú conservando identificadores estables y orden', () async {
    const menu = [
      Producto(id: 'p1', nombre: 'Café Americano', categoria: 'Bebidas calientes', precio: 3500, minutosPreparacion: 3),
      Producto(id: 'p2', nombre: 'Cappuccino', categoria: 'Bebidas calientes', precio: 4500, minutosPreparacion: 5),
    ];
    await _esperarEventos();
    await container.read(catalogoViewModelProvider.notifier).cargarMenuInicial(menu);
    await _esperarEventos();
    final productos = container.read(catalogoViewModelProvider).productos!;
    expect(productos.map((p) => p.id), ['p1', 'p2']);
    expect(productos.map((p) => p.nombre), ['Café Americano', 'Cappuccino']);
  });

  test('cambia disponibilidad mediante su caso de uso', () async {
    await _esperarEventos();
    await container.read(catalogoViewModelProvider.notifier)
        .cambiarDisponibilidad('1', false);
    await _esperarEventos();
    expect(container.read(catalogoViewModelProvider).productos!.first.disponible, isFalse);
  });

  test('traduce fallas de infraestructura a mensajes de presentación', () async {
    await _esperarEventos();
    repositorio.emitirError(const Falla('unavailable'));
    await _esperarEventos();
    expect(container.read(catalogoViewModelProvider).error, 'Sin conexión: revisa tu internet');
  });
}

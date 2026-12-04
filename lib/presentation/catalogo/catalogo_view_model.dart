import 'dart:async';

import 'package:express_bites/domain/entities/producto.dart';
import 'package:express_bites/domain/usecases/observar_catalogo.dart';
import 'package:express_bites/presentation/mensajes_falla.dart';
import 'package:express_bites/presentation/providers/dependencies_providers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/**@immutable
class CatalogoEstado {
  const CatalogoEstado({
    this.productos,
    this.error,
    this.categoriaSeleccionada,
    this.busqueda = '',
    this.guardando = false,
  });

  final List<Producto>? productos;
  final String? error;
  final String? categoriaSeleccionada;
  final String busqueda;
  final bool guardando;

  bool get cargando => productos == null;

  List<String> get categorias => (productos ?? const <Producto>[])
      .map((producto) => producto.categoria)
      .toSet()
      .toList(growable: false);

  List<Producto> get productosFiltrados {
    final categoria = categoriaSeleccionada;
    final consulta = busqueda.trim().toLowerCase();
    return (productos ?? const <Producto>[])
        .where((producto) {
          final porCategoria =
              categoria == null || producto.categoria == categoria;
          final porNombre =
              consulta.isEmpty ||
              producto.nombre.toLowerCase().contains(consulta);
          return producto.disponible && porCategoria && porNombre;
        })
        .toList(growable: false);
  }

  CatalogoEstado copyWith({
    List<Producto>? productos,
    bool limpiarProductos = false,
    String? error,
    bool limpiarError = false,
    String? categoriaSeleccionada,
    bool limpiarCategoria = false,
    String? busqueda,
    bool? guardando,
  }) => CatalogoEstado(
    productos: limpiarProductos ? null : (productos ?? this.productos),
    error: limpiarError ? null : (error ?? this.error),
    categoriaSeleccionada: limpiarCategoria
        ? null
        : (categoriaSeleccionada ?? this.categoriaSeleccionada),
    busqueda: busqueda ?? this.busqueda,
    guardando: guardando ?? this.guardando,
  );
}

/// ViewModel MVVM administrado por Riverpod. Su estado es inmutable; las
/// dependencias siguen entrando desde el dominio mediante casos de uso.
class CatalogoViewModel extends Notifier<CatalogoEstado> {
  StreamSubscription<List<Producto>>? _suscripcion;
  bool _disposed = false;

  @override
  CatalogoEstado build() {
    final observar = ref.watch(observarCatalogoProvider);
    ref.onDispose(() {
      _disposed = true;
      unawaited(_suscripcion?.cancel());
    });
    scheduleMicrotask(() {
      if (ref.mounted) _escuchar(observar);
    });
    return const CatalogoEstado();
  }

  void _escuchar(ObservarCatalogo observar) {
    _suscripcion = observar().listen(
      (lista) {
        if (_disposed || !ref.mounted) return;
        state = state.copyWith(
          productos: List.unmodifiable(lista),
          limpiarError: true,
        );
      },
      onError: (Object error, StackTrace stackTrace) {
        if (_disposed || !ref.mounted) return;
        state = state.copyWith(
          error: mensajeDeFalla(error),
          productos: state.productos ?? const <Producto>[],
        );
      },
    );
  }

  void buscar(String texto) {
    if (state.busqueda == texto) return;
    state = state.copyWith(busqueda: texto);
  }

  void seleccionarCategoria(String? categoria) {
    if (state.categoriaSeleccionada == categoria) return;
    state = state.copyWith(
      categoriaSeleccionada: categoria,
      limpiarCategoria: categoria == null,
    );
  }

  Future<void> reintentar() async {
    await _suscripcion?.cancel();
    if (!ref.mounted) return;
    state = state.copyWith(limpiarProductos: true, limpiarError: true);
    _escuchar(ref.read(observarCatalogoProvider));
  }

  Future<void> cargarMenuInicial(List<Producto> productos) async {
    state = state.copyWith(guardando: true, limpiarError: true);
    try {
      await ref.read(cargarMenuInicialProvider)(productos);
    } catch (error) {
      if (!ref.mounted) return;
      state = state.copyWith(error: mensajeDeFalla(error));
    } finally {
      if (ref.mounted) state = state.copyWith(guardando: false);
    }
  }

  Future<void> cambiarDisponibilidad(String id, bool disponible) async {
    state = state.copyWith(limpiarError: true);
    try {
      await ref.read(cambiarDisponibilidadProvider)(id, disponible);
      if (!ref.mounted) return;
    } catch (error) {
      if (!ref.mounted) return;
      state = state.copyWith(error: mensajeDeFalla(error));
    }
  }

  void limpiarError() {
    if (state.error != null) state = state.copyWith(limpiarError: true);
  }
}
**/

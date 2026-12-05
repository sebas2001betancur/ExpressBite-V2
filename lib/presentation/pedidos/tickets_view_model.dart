import 'dart:async';

import 'package:express_bites/domain/entities/estado_pedido.dart';
import 'package:express_bites/domain/entities/pedido.dart';
import 'package:express_bites/domain/entities/usuario.dart';
import 'package:express_bites/presentation/providers/dependencies_providers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

@immutable
class TicketsEstado {
  const TicketsEstado({
    this.pedidos,
    this.locales = const [],
    this.error,
    this.cargaLocalTerminada = false,
  });

  final List<Pedido>? pedidos;
  final List<Pedido> locales;
  final String? error;
  final bool cargaLocalTerminada;

  bool get cargando => pedidos == null && !cargaLocalTerminada && error == null;

  List<Pedido> get _listaVisible =>
      (pedidos == null || pedidos!.isEmpty) ? locales : pedidos!;

  Pedido? get ticketActivo {
    for (final pedido in _listaVisible) {
      if (pedido.estado != EstadoPedido.entregado) return pedido;
    }
    return null;
  }

  bool get esCopiaLocal =>
      ticketActivo != null && (pedidos == null || pedidos!.isEmpty);

  List<Pedido> get historial {
    final lista = [..._listaVisible]
      ..sort((a, b) => b.creadoEn.compareTo(a.creadoEn));
    return List.unmodifiable(lista);
  }

  Pedido? buscar(String id) {
    for (final pedido in _listaVisible) {
      if (pedido.id == id) return pedido;
    }
    return null;
  }

  TicketsEstado copyWith({
    List<Pedido>? pedidos,
    bool limpiarPedidos = false,
    List<Pedido>? locales,
    String? error,
    bool limpiarError = false,
    bool? cargaLocalTerminada,
  }) => TicketsEstado(
    pedidos: limpiarPedidos ? null : (pedidos ?? this.pedidos),
    locales: locales ?? this.locales,
    error: limpiarError ? null : (error ?? this.error),
    cargaLocalTerminada: cargaLocalTerminada ?? this.cargaLocalTerminada,
  );
}

/// Sincroniza historial remoto y caché local. El ciclo de vida de la escucha
/// pertenece al provider, no a un State de Flutter.
class TicketsViewModel extends Notifier<TicketsEstado> {
  TicketsViewModel(this._usuario);

  final Usuario _usuario;
  StreamSubscription<List<Pedido>>? _suscripcion;
  final Map<String, EstadoPedido> _estados = {};
  bool _sembrado = false;
  bool _disposed = false;

  @override
  TicketsEstado build() {
    ref.watch(observarMisPedidosProvider);
    ref.watch(leerTicketsLocalesProvider);
    ref.watch(reemplazarTicketsLocalesProvider);
    ref.watch(notificadorProvider);
    ref.onDispose(() {
      _disposed = true;
      unawaited(_suscripcion?.cancel());
    });
    scheduleMicrotask(() {
      if (ref.mounted) _iniciar();
    });
    return const TicketsEstado();
  }

  Future<void> _iniciar() async {
    try {
      final locales = await ref.read(leerTicketsLocalesProvider)(_usuario.uid);
      if (_disposed || !ref.mounted) return;
      for (final pedido in locales) {
        _estados[pedido.id] = pedido.estado;
      }
      _sembrado = locales.isNotEmpty;
      state = state.copyWith(
        locales: List.unmodifiable(locales),
        cargaLocalTerminada: true,
      );
    } catch (_) {
      if (_disposed || !ref.mounted) return;
      state = state.copyWith(cargaLocalTerminada: true);
    }

    if (_disposed || !ref.mounted) return;
    _suscripcion = ref
        .read(observarMisPedidosProvider)(_usuario.uid)
        .listen(
          _alRecibir,
          onError: (Object error, StackTrace stackTrace) {
            if (_disposed || !ref.mounted) return;
            state = state.copyWith(
              limpiarPedidos: true,
              error: 'No se pudieron leer tus pedidos',
            );
          },
        );
  }

  void _alRecibir(List<Pedido> lista) {
    if (_disposed || !ref.mounted) return;
    for (final pedido in lista) {
      final anterior = _estados[pedido.id];
      if (_sembrado &&
          anterior != null &&
          anterior != EstadoPedido.listo &&
          pedido.estado == EstadoPedido.listo) {
        unawaited(
          ref
              .read(notificadorProvider)
              .avisar(
                'Tu pedido está listo',
                'Pasa por la barra con el código ${pedido.claimId}',
              ),
        );
      }
      _estados[pedido.id] = pedido.estado;
    }
    _sembrado = true;

    if (lista.isEmpty && state.locales.isNotEmpty) {
      state = state.copyWith(pedidos: const [], limpiarError: true);
    } else {
      state = state.copyWith(
        pedidos: List.unmodifiable(lista),
        locales: lista.isEmpty ? state.locales : List.unmodifiable(lista),
        limpiarError: true,
      );
      if (lista.isNotEmpty) unawaited(_persistirLocales(lista));
    }
  }

  Future<void> _persistirLocales(List<Pedido> pedidos) async {
    if (_disposed || !ref.mounted) return;
    try {
      await ref.read(reemplazarTicketsLocalesProvider)(_usuario.uid, pedidos);
    } catch (_) {
      // El error de caché no interrumpe la consulta remota.
    }
  }
}

import 'dart:async';

import 'package:express_bites/domain/entities/estado_pedido.dart';
import 'package:express_bites/domain/entities/pedido.dart';
import 'package:express_bites/domain/usecases/observar_pedidos_entrantes.dart';
import 'package:express_bites/presentation/mensajes_falla.dart';
import 'package:express_bites/presentation/providers/dependencies_providers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/**@immutable
class PersonalEstado {
  const PersonalEstado({this.pedidos, this.error});
  final List<Pedido>? pedidos;
  final String? error;
  bool get cargando => pedidos == null && error == null;

  PersonalEstado copyWith({
    List<Pedido>? pedidos,
    bool limpiarPedidos = false,
    String? error,
    bool limpiarError = false,
  }) => PersonalEstado(
    pedidos: limpiarPedidos ? null : (pedidos ?? this.pedidos),
    error: limpiarError ? null : (error ?? this.error),
  );
}

class PersonalViewModel extends Notifier<PersonalEstado> {
  StreamSubscription<List<Pedido>>? _suscripcion;
  bool _disposed = false;

  @override
  PersonalEstado build() {
    final observar = ref.watch(observarPedidosEntrantesProvider);
    ref.watch(marcarPedidoListoProvider);
    ref.watch(validarEntregaProvider);
    ref.onDispose(() {
      _disposed = true;
      unawaited(_suscripcion?.cancel());
    });
    scheduleMicrotask(() {
      if (ref.mounted) _escuchar(observar);
    });
    return const PersonalEstado();
  }

  void _escuchar(ObservarPedidosEntrantes observar) {
    debugPrint('========== PEDIDOS PERSONAL ==========');
    debugPrint('Iniciando escucha de pedidos entrantes');

    _suscripcion = observar().listen(
      (lista) {
        if (_disposed || !ref.mounted) return;

        debugPrint('PEDIDOS RECIBIDOS: ${lista.length}');

        for (final pedido in lista) {
          debugPrint(
            'Pedido: ${pedido.id} | '
            'Estado: ${pedido.estado.name} | '
            'UID: ${pedido.uid}',
          );
        }

        state = state.copyWith(
          pedidos: List.unmodifiable(lista),
          limpiarError: true,
        );
      },
      onError: (Object error, StackTrace stackTrace) {
        if (_disposed || !ref.mounted) return;

        debugPrint('========== ERROR PEDIDOS PERSONAL ==========');
        debugPrint('Tipo: ${error.runtimeType}');
        debugPrint('Error: $error');
        debugPrint('Mensaje: ${mensajeDeFalla(error)}');
        debugPrintStack(stackTrace: stackTrace);
        debugPrint('============================================');

        state = state.copyWith(
          error: mensajeDeFalla(error),
          pedidos: state.pedidos ?? const <Pedido>[],
        );
      },
    );
  }

  Future<void> reintentar() async {
    await _suscripcion?.cancel();
    if (!ref.mounted) return;
    state = state.copyWith(limpiarPedidos: true, limpiarError: true);
    _escuchar(ref.read(observarPedidosEntrantesProvider));
  }

  Future<void> marcarListo(String id) async {
    try {
      await ref.read(marcarPedidoListoProvider)(id);
      if (!ref.mounted) return;
      state = state.copyWith(limpiarError: true);
    } catch (error) {
      if (!ref.mounted) return;
      state = state.copyWith(error: mensajeDeFalla(error));
    }
  }

  Future<bool> validar(String claimId) async {
    final buscado = claimId.trim().toUpperCase();
    if (buscado.isEmpty) {
      state = state.copyWith(error: 'Escribe el Claim ID del cliente.');
      return false;
    }

    Pedido? encontrado;
    for (final pedido in state.pedidos ?? const <Pedido>[]) {
      if (pedido.claimId == buscado) {
        encontrado = pedido;
        break;
      }
    }

    if (encontrado == null) {
      state = state.copyWith(
        error:
            'No hay un pedido activo con el código $buscado '
            '(no existe o ya se entregó)',
      );
      return false;
    }
    if (encontrado.estado != EstadoPedido.listo) {
      state = state.copyWith(
        error: 'El pedido ${encontrado.claimId} aún no está listo',
      );
      return false;
    }

    try {
      await ref.read(validarEntregaProvider)(buscado);
      if (!ref.mounted) return false;
      state = state.copyWith(limpiarError: true);
      return true;
    } catch (error) {
      if (!ref.mounted) return false;
      state = state.copyWith(error: mensajeDeFalla(error));
      return false;
    }
  }
}
**/

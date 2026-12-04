import 'dart:async';

import 'package:express_bites/domain/entities/rol.dart';
import 'package:express_bites/domain/entities/usuario.dart';
import 'package:express_bites/presentation/mensajes_falla.dart';
import 'package:express_bites/presentation/providers/dependencies_providers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/**@immutable
class CuentaEstado {
  const CuentaEstado({
    this.usuario,
    this.esperando = true,
    this.ocupado = false,
    this.error,
  });

  final Usuario? usuario;
  final bool esperando;
  final bool ocupado;
  final String? error;

  CuentaEstado copyWith({
    Usuario? usuario,
    bool limpiarUsuario = false,
    bool? esperando,
    bool? ocupado,
    String? error,
    bool limpiarError = false,
  }) => CuentaEstado(
    usuario: limpiarUsuario ? null : (usuario ?? this.usuario),
    esperando: esperando ?? this.esperando,
    ocupado: ocupado ?? this.ocupado,
    error: limpiarError ? null : (error ?? this.error),
  );
}

class CuentaViewModel extends Notifier<CuentaEstado> {
  StreamSubscription<Usuario?>? _suscripcion;

  @override
  CuentaEstado build() {
    final cuenta = ref.watch(cuentaRepositoryProvider);
    ref.onDispose(() => unawaited(_suscripcion?.cancel()));
    scheduleMicrotask(() {
      if (!ref.mounted) return;
      _suscripcion = cuenta.sesion().listen(
        (usuario) {
          if (!ref.mounted) return;
          state = state.copyWith(
            usuario: usuario,
            limpiarUsuario: usuario == null,
            esperando: false,
            limpiarError: true,
          );
        },
        onError: (Object error, StackTrace stackTrace) {
          if (!ref.mounted) return;
          state = state.copyWith(
            limpiarUsuario: true,
            esperando: false,
            error: mensajeDeFalla(error),
          );
        },
      );
    });
    return const CuentaEstado();
  }

  Future<void> enviar({
    required bool registro,
    required String correo,
    required String clave,
    Rol rol = Rol.cliente,
  }) async {
    state = state.copyWith(ocupado: true, limpiarError: true);
    final cuenta = ref.read(cuentaRepositoryProvider);
    try {
      if (registro) {
        await cuenta.registrar(correo.trim(), clave, rol);
      } else {
        await cuenta.iniciar(correo.trim(), clave);
      }
      if (!ref.mounted) return;
    } catch (error) {
      if (!ref.mounted) return;
      state = state.copyWith(error: mensajeDeFalla(error));
    } finally {
      if (ref.mounted) state = state.copyWith(ocupado: false);
    }
  }

  Future<void> salir() async {
    try {
      await ref.read(cuentaRepositoryProvider).salir();
      if (!ref.mounted) return;
      state = state.copyWith(limpiarError: true);
    } catch (error) {
      if (!ref.mounted) return;
      state = state.copyWith(error: mensajeDeFalla(error));
    }
  }
}
**/

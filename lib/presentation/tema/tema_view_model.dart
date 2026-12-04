import 'dart:async';

import 'package:express_bites/domain/repositories/preferencias_repository.dart';
import 'package:material_ui/material_ui.dart';
import 'package:express_bites/presentation/providers/dependencies_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/**class TemaViewModel extends Notifier<ModoTema> {
  @override
  ModoTema build() {
    final preferencias = ref.watch(preferenciasRepositoryProvider);
    scheduleMicrotask(() async {
      if (!ref.mounted) return;
      try {
        final tema = await preferencias.leerTema();
        if (!ref.mounted) return;
        state = tema;
      } on Exception {
        if (!ref.mounted) return;
        state = ModoTema.sistema;
      }
    });
    return ModoTema.sistema;
  }

  Future<void> cambiar(ThemeMode nuevo) async {
    state = switch (nuevo) {
      ThemeMode.light => ModoTema.claro,
      ThemeMode.dark => ModoTema.oscuro,
      ThemeMode.system => ModoTema.sistema,
    };
    try {
      await ref.read(preferenciasRepositoryProvider).guardarTema(state);
    } on Exception {
      // El cambio se mantiene en memoria aunque falle la persistencia.
    }
  }

  Future<void> alternar() async {
    final siguiente = switch (state) {
      ModoTema.sistema => ModoTema.claro,
      ModoTema.claro => ModoTema.oscuro,
      ModoTema.oscuro => ModoTema.sistema,
    };
    state = siguiente;
    try {
      await ref.read(preferenciasRepositoryProvider).guardarTema(siguiente);
    } on Exception {
      // El tema seleccionado continúa activo durante esta sesión.
    }
  }
}

// El mapeo se conserva en presentación para no filtrar Flutter al dominio.

extension ModoTemaExtension on ModoTema {
  ThemeMode get themeMode => switch (this) {
    ModoTema.claro => ThemeMode.light,
    ModoTema.oscuro => ThemeMode.dark,
    ModoTema.sistema => ThemeMode.system,
  };
}
**/

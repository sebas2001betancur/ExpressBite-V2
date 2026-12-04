import 'dart:async';

import 'package:express_bites/presentation/providers/dependencies_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/**class ConexionViewModel extends Notifier<bool> {
  StreamSubscription<bool>? _suscripcion;

  @override
  bool build() {
    final conectividad = ref.watch(conectividadRepositoryProvider);
    ref.onDispose(() => unawaited(_suscripcion?.cancel()));
    scheduleMicrotask(() {
      if (!ref.mounted) return;
      _suscripcion = conectividad.enLinea().listen((valor) {
        if (ref.mounted && state != valor) state = valor;
      });
    });
    return true;
  }
}
**/

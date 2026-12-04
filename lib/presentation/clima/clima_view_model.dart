import 'dart:async';

import 'package:express_bites/domain/entities/clima.dart';
import 'package:express_bites/domain/usecases/obtener_clima.dart';
import 'package:express_bites/presentation/mensajes_falla.dart';
import 'package:express_bites/presentation/providers/dependencies_providers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/**enum EstadoClima { cargando, listo, error }

@immutable
class ClimaEstado {
  const ClimaEstado({
    this.estado = EstadoClima.cargando,
    this.clima,
    this.error,
  });

  final EstadoClima estado;
  final Clima? clima;
  final String? error;
  String get categoriaSugerida => clima?.categoriaSugerida ?? 'Bebidas calientes';
}

class ClimaViewModel extends Notifier<ClimaEstado> {
  @override
  ClimaEstado build() {
    final obtener = ref.watch(obtenerClimaProvider);
    scheduleMicrotask(() {
      if (ref.mounted) cargar(obtener);
    });
    return const ClimaEstado();
  }

  Future<void> cargar([ObtenerClima? obtener]) async {
    final ObtenerClima consulta = obtener ?? ref.read(obtenerClimaProvider);
    state = const ClimaEstado(estado: EstadoClima.cargando);
    try {
      final resultado = await consulta.call();
      if (!ref.mounted) return;
      state = ClimaEstado(estado: EstadoClima.listo, clima: resultado);
    } catch (error) {
      if (!ref.mounted) return;
      state = ClimaEstado(
        estado: EstadoClima.error,
        error: mensajeDeFalla(error),
      );
    }
  }
}
**/

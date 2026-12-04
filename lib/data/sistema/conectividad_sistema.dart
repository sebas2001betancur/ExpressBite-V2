import 'dart:async';

import 'package:express_bites/domain/repositories/conectividad_repository.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

/// Comprueba periódicamente si existe acceso real a internet.
/**class ConectividadSistema implements ConectividadRepository {
  ConectividadSistema({this.intervalo = const Duration(seconds: 6)});

  final Duration intervalo;

  @override
  Stream<bool> enLinea() async* {
    bool? anterior;

    while (true) {
      final ahora = await _hayRed();

      if (ahora != anterior) {
        anterior = ahora;
        yield ahora;
      }

      await Future<void>.delayed(intervalo);
    }
  }

  Future<bool> _hayRed() async {
    try {
      return await InternetConnection().hasInternetAccess;
    } catch (_) {
      return false;
    }
  }
}**/

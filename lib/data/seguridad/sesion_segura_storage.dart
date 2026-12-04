import 'dart:convert';

import 'package:express_bites/domain/entities/rol.dart';
import 'package:express_bites/domain/entities/usuario.dart';
import 'package:express_bites/domain/repositories/sesion_segura.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/**class SesionSeguraStorage implements SesionSegura {
  SesionSeguraStorage([FlutterSecureStorage? almacenamiento])
    : _almacenamiento = almacenamiento ?? const FlutterSecureStorage();

  static const _clave = 'sesion_expressbites';
  final FlutterSecureStorage _almacenamiento;

  @override
  Future<void> guardar(Usuario usuario) async {
    try {
      await _almacenamiento.write(
        key: _clave,
        value: jsonEncode({
          'uid': usuario.uid,
          'correo': usuario.correo,
          'rol': usuario.rol.name,
        }),
      );
    } on Exception {
      // Guardar la sesión es una ayuda para el modo sin conexión: si falla, la
      // app sigue funcionando con conexión.
    }
  }

  @override
  Future<Usuario?> leer() async {
    try {
      final texto = await _almacenamiento.read(key: _clave);
      if (texto == null) return null;
      final json = jsonDecode(texto) as Map<String, dynamic>;
      return Usuario(
        uid: json['uid'] as String,
        correo: json['correo'] as String,
        rol: Rol.desdeTexto(json['rol'] as String?),
      );
    } on Exception {
      return null;
    }
  }

  @override
  Future<void> borrar() async {
    try {
      await _almacenamiento.delete(key: _clave);
    } on Exception {
      // Nada que borrar o almacenamiento no disponible.
    }
  }
}
**/

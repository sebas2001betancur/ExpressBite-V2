import 'package:express_bites/domain/failures/falla.dart';

/// Mensajes de presentación compatibles con los mensajes del proyecto V1.
/// Los códigos adicionales solo existen para traducir fallos internos de V2.
String mensajeDeFalla(Object error) {
  if (error is! Falla) return 'Error: $error';

  return switch (error.codigo) {
    'email-already-in-use' => 'Ese correo ya tiene una cuenta',
    'weak-password' => 'La contraseña es muy corta: usa al menos 6 caracteres',
    'invalid-email' => 'El correo no tiene un formato válido',
    'invalid-credential' ||
    'user-not-found' ||
    'wrong-password' => 'Correo o contraseña incorrectos',
    'network-request-failed' ||
    'sin-conexion' ||
    'unavailable' => 'Sin conexión: revisa tu internet',
    'tiempo-agotado' => 'La respuesta tardó demasiado. Intenta de nuevo',
    'permission-denied' => 'Tu cuenta no tiene permiso para esta acción',
    'tamano-requerido' => 'Selecciona un tamaño antes de continuar',
    'carrito-vacio' => 'Tu carrito está vacío',
    'hora-invalida' || 'franja-invalida' =>
      'La recogida debe ser al menos 15 minutos después de ahora',
    'franja-requerida' => 'Elige una franja de recogida',
    'requiere-conexion' => 'Esta acción necesita internet',
    'pedido-no-listo' => 'El pedido todavía no está listo para recoger',
    'claim-vacio' => 'Escribe el Claim ID del cliente',
    'claim-inexistente' || 'ya-entregado' =>
      'No hay un pedido activo con ese código (no existe o ya se entregó)',
    'base-local' => 'No se pudo leer la copia guardada en el teléfono',
    'datos-corruptos' ||
    'respuesta-invalida' => 'El servicio respondió algo que no entendemos',
    'servidor-400' ||
    'servidor-401' ||
    'servidor-403' ||
    'servidor-404' ||
    'servidor-429' ||
    'servidor-500' ||
    'servidor-502' ||
    'servidor-503' => 'Error: ${error.codigo}',
    'rol-no-disponible' => 'No se pudo leer tu sesión. Revisa tu conexión',
    'api-error' => 'Error: ${error.codigo}',
    _ => 'Error: ${error.codigo}',
  };
}

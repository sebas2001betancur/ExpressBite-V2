# Validación del paquete — ExpressBites V2 / Riverpod

## Verificaciones estáticas realizadas

- `docs/alcance.md` mantiene la especificación funcional de V1.
- Se conservan el mockup y las nueve capturas originales.
- La implementación de presentación usa `flutter_riverpod 3.5.0` y `Notifier`.
- No quedan referencias de `ChangeNotifier`, `ListenableBuilder` ni `FamilyNotifier` en `lib/presentation`.
- Los ViewModels exponen estados inmutables y las pantallas consumen providers.
- Los argumentos de familia de Riverpod 3 se pasan al constructor de los `Notifier`; `build()` no recibe argumento.
- Se comprobó que todos los imports internos `package:express_bites/...` apuntan a archivos existentes.
- `tool/verificar_arquitectura.py` comprueba el límite entre dominio, presentación y datos.
- `test/arquitectura_test.dart` agrega una regresión para asegurar el uso de Riverpod y evitar volver a ChangeNotifier/ListenableBuilder.

## Validaciones no ejecutadas

El entorno de preparación no contiene Flutter ni Dart. Por tanto, no afirmo haber ejecutado:

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

El `pubspec.yaml` ya declara Riverpod 3.5.0; se debe ejecutar `flutter pub get` para resolver la dependencia y actualizar `pubspec.lock`. Luego ejecutar análisis, pruebas y app en emulador/dispositivo. No se certifica compilación ni paridad visual en ejecución hasta completar esos pasos.

## Compatibilidad de SDK

- La revisión guardada en `.metadata` corresponde a Flutter **3.47.0 stable**, con Dart **3.13.0**.
- `pubspec.yaml` exige Dart `>=3.13.0 <4.0.0` y Flutter `>=3.47.0`.
- Riverpod 3.5.0 requiere Dart 3.12 o superior; Flutter 3.47.0/Dart 3.13.0 cumple ese requisito.

## Pendientes de aceptación manual

1. Probar el registro e inicio de sesión con ambos roles.
2. Comparar las nueve pantallas de V2 y V1 en el mismo dispositivo, densidad y versión de Flutter.
3. Probar flujo completo de pedido, estados, Claim ID y notificaciones.
4. Desconectar red y probar catálogo, ticket e historial local.
5. Revisar reglas Firestore con cuentas de cliente y personal.

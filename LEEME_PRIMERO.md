# ExpressBites V2 — equivalente a V1, con implementación Riverpod

V1 es la especificación del producto. V2 debe presentar los mismos objetivos, alcance, requisitos, roles, reglas, pantallas, navegación y resultados. No se agregan ni eliminan funcionalidades. La diferencia permitida está dentro del código.

## Diferencia técnica de V2

V2 aplica tres capas (`presentation`, `domain`, `data`) y una composición raíz (`app`), con MVVM, Repository Pattern y casos de uso. La gestión del estado se migró de `ChangeNotifier` a Riverpod 3.5.0: ViewModels basados en `Notifier`, estado inmutable y providers explícitos. Los repositorios y casos de uso permanecen desacoplados de Flutter y Firebase.

La guía de migración Riverpod 3 retiró `FamilyNotifier`; los ViewModels parametrizados (`CarritoViewModel` y `TicketsViewModel`) extienden `Notifier` y reciben el argumento de familia en el constructor, con `build()` sin argumento.

## Antes de ejecutar

1. Abre la carpeta del proyecto en Flutter.
2. Asegúrate de usar Dart 3.13 o superior y Flutter 3.47 o superior.
3. Ejecuta `flutter pub get` para resolver Riverpod y `material_ui`, e incorporar ambas dependencias al `pubspec.lock`.
4. Verifica que `lib/firebase_options.dart` y `android/app/google-services.json` correspondan al Firebase correcto.
5. Ejecuta:

   ```bash
   flutter analyze
   flutter test
   flutter run
   ```

6. Prueba login/registro, catálogo, filtros, personalización, carrito, franjas, confirmación, ticket local, historial, cambio a listo y validación de entrega.

## Firebase y Android

- Activar Authentication con correo/contraseña.
- Crear Firestore y publicar `firestore.rules`.
- Consultar `docs/configuracion_firebase.md`.
- Consultar `docs/configuracion_android.md` para notificaciones y permisos.

## Documentos

- `docs/alcance.md`: alcance original de V1.
- `docs/mockup/`: referencia visual de V1.
- `docs/paridad_v1_v2.md`: mapa de equivalencia.
- `docs/arquitectura_actual.md`: arquitectura técnica implementada en V2.
- `docs/riverpod_migration.md`: decisión y detalles de la migración de estado.
- `docs/validacion_entrega.md`: validaciones ejecutadas y pendientes.

## Límite de la verificación actual

El paquete se revisó estáticamente y se comprobó la dirección de dependencias. En el entorno de preparación no hay SDK Flutter/Dart, por eso no se certifica todavía `flutter analyze`, `flutter test`, `flutter run` ni paridad visual mediante capturas ejecutadas. Esos pasos son obligatorios antes de la entrega académica.

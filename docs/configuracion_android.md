# Configuración Android

Android es la plataforma objetivo indicada por la especificación V1. El proyecto usa Firebase, almacenamiento seguro y notificaciones locales.

## Verificar configuración

- En `android/app/build.gradle.kts`, confirma el `minSdk` requerido por las dependencias actuales.
- Verifica que el permiso `POST_NOTIFICATIONS` esté declarado en `android/app/src/main/AndroidManifest.xml` cuando corresponda.
- Conserva la configuración de desugaring que requiere la versión instalada de `flutter_local_notifications`.
- Reemplaza `android/app/google-services.json` por el archivo del proyecto Firebase que ejecutarás.

Después de configurar Android, ejecuta:

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

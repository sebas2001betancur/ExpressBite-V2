# Configuración de Firebase — ExpressBites V2

Esta configuración permite ejecutar el mismo flujo de ExpressBites definido en V1 usando los adaptadores de datos de V2.

## 1. Crear y configurar el proyecto

1. Crea o selecciona un proyecto en Firebase Console.
2. Habilita **Authentication → Sign-in method → Email/Password**.
3. Crea Cloud Firestore.
4. Registra la aplicación Android usando el `applicationId` definido en `android/app/build.gradle.kts`.

## 2. Configuración FlutterFire

Desde la raíz del proyecto:

```bash
dart pub global activate flutterfire_cli
firebase login
flutterfire configure
```

El archivo generado `lib/firebase_options.dart` debe corresponder al proyecto correcto. También verifica el `android/app/google-services.json` local. No compartas archivos de configuración de otro proyecto al publicar el repositorio.

## 3. Reglas de seguridad

Publica el contenido de `firestore.rules`. Las reglas aplican permisos por rol para catálogo y pedidos. El rol seleccionado en el registro se almacena en `usuarios/{uid}`; la modificación posterior del rol está bloqueada.

## 4. Colecciones

- `usuarios/{uid}`: correo y rol.
- `productos/{id}`: nombre, categoría, precio, minutos de preparación y disponibilidad.
- `pedidos/{id}`: Claim ID, usuario, líneas personalizadas, total, franja, estado y fecha de creación.

El formato interno de los documentos en V2 puede diferir del DTO de V1; la equivalencia exigida es la del flujo y el resultado de usuario. `docs/paridad_v1_v2.md` explica esa separación.

## 5. Ejecutar

```bash
flutter pub get
flutter run
```

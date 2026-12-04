# ExpressBites — Pick & Go

Aplicación Flutter para pedidos anticipados de la cafetería. La versión 2 mantiene exactamente la definición funcional de la versión 1; la diferencia está en la implementación interna.

## Fuente de verdad del producto

- `docs/alcance.md`: objetivos, alcance, requisitos, actores, reglas de negocio, historias y flujos; se conserva como especificación canónica de V1.
- `docs/mockup/`: mockup y nueve capturas visuales originales de V1.
- `docs/paridad_v1_v2.md`: matriz de equivalencia entre el producto de V1 y su implementación V2.

V2 no incorpora requisitos, pantallas ni comportamientos exclusivos. Deben coincidir objetivos, alcance, actores, funcionalidades, reglas, validaciones, mensajes, navegación, resultados y presentación visual.

## Arquitectura exigida

El proyecto conserva las tres capas y los patrones trabajados en el curso:

```text
lib/
├── app/              composición raíz e inyección de dependencias
├── domain/           entidades, contratos de repositorio y casos de uso
├── data/             adaptadores Firebase, SQLite, REST y servicios locales
├── presentation/     pantallas, ViewModels y providers de estado
└── main.dart         inicialización y composición concreta
```

**MVVM + Clean Architecture + Repository Pattern.** La presentación consume casos de uso; los casos de uso dependen de contratos del dominio; `data` implementa esos contratos. `main.dart` arma las implementaciones concretas.

La gestión de estado de V2 usa **Riverpod 3.5.0** con `Notifier`/`NotifierProvider`. Los ViewModels exponen estados inmutables y acciones; la UI observa providers con `ConsumerWidget`/`ConsumerStatefulWidget`, `ref.watch` y `ref.read`. Los providers inyectan contratos y casos de uso. Esto reemplaza el mecanismo ChangeNotifier/ListenableBuilder de la implementación original sin cambiar la experiencia del usuario.

## SDK y dependencias principales

- Flutter SDK objetivo: **3.47.0 stable**. La revisión registrada en `.metadata` corresponde a esa versión.
- Dart SDK objetivo: **3.13.0** (incluido con Flutter 3.47.0).
- Restricciones de `pubspec.yaml`: Dart `>=3.13.0 <4.0.0` y Flutter `>=3.47.0`.
- `flutter_riverpod: 3.5.0`.
- `material_ui: ^1.12.0`, para utilizar la biblioteca Material desacoplada recomendada desde Flutter 3.47+.
- Firebase Auth, Cloud Firestore, SQLite, SharedPreferences, Flutter Secure Storage, HTTP y notificaciones locales: versiones fijadas en `pubspec.yaml`/`pubspec.lock`.

El archivo `pubspec.lock` debe regenerarse con `flutter pub get` después de incorporar Riverpod. No entregamos un lock actualizado porque este entorno no dispone del SDK Flutter/Dart para resolver dependencias.

## Instalación y verificación

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

Antes de dar por certificada la entrega, ejecutar los cuatro comandos en el entorno Flutter de desarrollo y corregir cualquier diagnóstico que aparezca.

## Configurar Firebase

1. En Firebase Console, habilitar Authentication con correo/contraseña.
2. Crear Cloud Firestore.
3. Ejecutar `dart pub global activate flutterfire_cli` y `flutterfire configure`.
4. Confirmar que `lib/firebase_options.dart` y `android/app/google-services.json` pertenecen al proyecto Firebase correcto.
5. Publicar las reglas de `firestore.rules`.

Consulta `docs/configuracion_firebase.md` y `docs/configuracion_android.md`.

## Integridad y seguridad

No subir claves privadas, archivos de cuenta de servicio ni secretos a Git. Revisar `.gitignore` antes de cada commit. Los archivos de configuración cliente de Firebase deben corresponder al proyecto autorizado y las reglas de Firestore deben impedir que un cliente se asigne permisos de personal.

## Estado de validación

Se han realizado verificaciones estáticas de imports y dirección de dependencias. La migración de ViewModels a Riverpod y las pruebas asociadas están incluidas. `flutter analyze`, `flutter test`, compilación y comparación visual de la app en emulador **quedan pendientes de ejecución** en un entorno con Flutter instalado.

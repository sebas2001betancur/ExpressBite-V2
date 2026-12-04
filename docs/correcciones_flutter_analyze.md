# Correcciones de Flutter Analyze

Este paquete corrige los diagnósticos que aparecieron al ejecutar `flutter analyze` en la versión anterior.

## Errores de compilación corregidos

1. `ProductoDto.aFirestore`: se añadió el serializador requerido por `FirestoreCatalogoRepository`, manteniendo el esquema de Firestore (`nombre`, `categoria`, `precio`, `minutosPreparacion`, `disponible`) y omitiendo metadatos locales.
2. `CatalogoEstado`: `catalogo_vista.dart` importa explícitamente el ViewModel que declara el tipo de estado.
3. `ObtenerClima`: se tipó explícitamente el caso de uso y se invocó mediante `call()`, evitando la invocación nullable reportada por el analizador.
4. `carrito_view_model_test.dart`: los getters locales ilegales dentro de `main()` se cambiaron por funciones auxiliares `vm()` y `estado()`, y se actualizaron sus llamadas.

## Avisos corregidos

- Se eliminaron imports no utilizados de `puerta_acceso.dart`, `carrito_vista.dart` y `tickets_view_model_test.dart`.
- Se eliminó la variable local `acciones` no utilizada de `personal_shell.dart`.
- Se migraron los imports de Material a `package:material_ui/material_ui.dart` y se añadió `material_ui: ^1.12.0`, siguiendo la guía oficial de Flutter para la biblioteca Material desacoplada.

## Pasos necesarios en el equipo de desarrollo

Desde la raíz del proyecto ejecutar:

```bash
flutter pub get
flutter analyze
flutter test
```

`flutter pub get` actualiza `pubspec.lock` con la nueva dependencia `material_ui`. Este entorno de preparación no dispone del SDK Flutter/Dart, por lo que no se afirma que el analizador ni las pruebas se hayan ejecutado aquí.

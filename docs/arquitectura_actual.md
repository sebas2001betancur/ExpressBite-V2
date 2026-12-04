# Arquitectura técnica de ExpressBites V2

## Principio de diseño

La definición del producto se conserva en `alcance.md` y proviene de V1. Esta documentación describe únicamente la implementación técnica de V2. La aplicación mantiene el enfoque exigido en clase: tres capas, MVVM, Repository Pattern y Clean Architecture.

## Capas y dirección de dependencias

```text
                 ┌───────────────────────┐
                 │      PRESENTATION     │
                 │ Screens + ViewModels  │
                 │ Riverpod Notifiers    │
                 └───────────┬───────────┘
                             │ casos de uso
                             ▼
                 ┌───────────────────────┐
                 │        DOMAIN         │
                 │ Entities + Use Cases │
                 │ Repository contracts  │
                 └───────────▲───────────┘
                             │ implements
                             │
                 ┌───────────┴───────────┐
                 │         DATA          │
                 │ Firestore / SQLite    │
                 │ REST / local services │
                 └───────────────────────┘

            app/ + main.dart = composition root
```

- **Presentation:** pantallas, widgets, ViewModels, estados inmutables y providers. No importa SDKs de Firebase, SQLite o HTTP.
- **Domain:** entidades, reglas, fallos, contratos de repositorios y casos de uso. No depende de Flutter ni de infraestructura.
- **Data:** DTO, datasources y adaptadores concretos para Firestore, SQLite, HTTP, preferencias, sesión segura, conectividad y notificaciones.
- **App:** contenedor de dependencias tipado por contratos.
- **Composition root:** `main.dart` crea adaptadores y registra `Dependencias` en `ProviderScope`.

## MVVM con Riverpod

V2 mantiene MVVM. Los widgets representan la vista, los `*ViewModel` contienen estado y acciones de presentación, y el dominio ejecuta las operaciones mediante casos de uso.

La gestión del estado usa `flutter_riverpod 3.5.0`:

- `NotifierProvider` expone ViewModels síncronos.
- `NotifierProvider.family` separa el carrito y los tickets por usuario.
- `Notifier` inicializa el estado en `build()` y expone acciones públicas.
- Las clases `*Estado` son inmutables y publican cambios mediante `state = state.copyWith(...)`.
- `ConsumerWidget` observa estado con `ref.watch`; las acciones se invocan mediante `ref.read(provider.notifier)`.
- Los recursos de ciclo de vida (suscripciones de streams) se cancelan mediante `ref.onDispose`.
- Para notifiers con argumentos de familia, la API Riverpod 3 utiliza `Notifier` con argumento en constructor y `build()` sin argumento.

La selección de Riverpod también satisface la decisión de estado indicada en el alcance original de ExpressBites. No se utiliza BLoC ni se abandona MVVM.

## Inyección de dependencias

`Dependencias` agrupa los contratos del dominio. `dependenciasProvider` los expone dentro de Riverpod. Los providers de repositorios y casos de uso se construyen a partir de esos contratos. Esto permite sustituir adaptadores por fakes en las pruebas sin tocar los ViewModels ni las pantallas.

## Persistencia y servicios

| Dato/servicio | Implementación V2 | Resultado visible esperado (V1) |
|---|---|---|
| Cuenta y roles | Firebase Auth + perfil Firestore | Registro e inicio por correo/contraseña y selección de rol |
| Catálogo | Firestore + caché SQLite | Catálogo y última copia disponible sin conexión |
| Pedidos | Firestore | Crear, observar, marcar listo y validar Claim ID |
| Historial/ticket | Repositorio SQLite | Consultar tickets e historial local guardado |
| Preferencias | SharedPreferences | Conservar tema elegido |
| Sesión | Flutter Secure Storage | Restaurar sesión sin guardar contraseña |
| Clima | HTTP + DTO | Mostrar datos y categoría sugerida |
| Notificación | Flutter Local Notifications | Avisar cuando el pedido queda listo |

## Pruebas

- Dominio: entidades, reglas y construcción de pedidos.
- Casos de uso: operaciones y errores.
- Presentación: ProviderContainer, providers y transiciones de estado.
- Datos: repositorios, sincronización, caché, DTO y API.
- Arquitectura: el dominio no importa infraestructura y presentación no importa adaptadores concretos.

Ejecutar `flutter analyze` y `flutter test` localmente para confirmar este diseño con el SDK del proyecto.

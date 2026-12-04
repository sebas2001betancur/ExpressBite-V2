# Matriz de paridad funcional — V1 y V2

## Criterio

V1 es la fuente de verdad del producto. V2 no redefine requisitos ni agrega comportamientos. Debe conservar los mismos resultados visibles; la diferencia permitida es la implementación interna.

La especificación completa se conserva literalmente en [`alcance.md`](alcance.md), y los mockups/capturas originales se conservan en [`mockup/`](mockup/).

## Objetivos, alcance y requisitos

| Elemento | Fuente obligatoria | Criterio de V2 |
|---|---|---|
| Problema y objetivo | V1 `docs/alcance.md` | Mismo problema, objetivo y métricas |
| Stakeholders y actores | V1 `docs/alcance.md` | Cliente y Personal de barra; mismos roles |
| Restricciones | V1 `docs/alcance.md` | Flutter/Dart, plataforma Android, sin pasarela de pago real |
| Alcance incluido/excluido | V1 `docs/alcance.md` | No incorporar módulos ajenos al alcance |
| RN-01 a RN-05 | V1 `docs/alcance.md` | Mismas validaciones y resultados |
| HU y casos de uso | V1 `docs/alcance.md` | Mismos flujos y excepciones |
| Flujo de pantallas | V1 `docs/alcance.md` | Mismas pantallas y navegación |
| Lineamientos visuales | V1 `docs/alcance.md` | Paleta y componentes de V1 |

## Paridad de pantallas

| Pantalla/flujo V1 | Comportamiento que debe conservar | Implementación V2 |
|---|---|---|
| Login/registro | Correo, contraseña, validaciones, ingresar/crear cuenta y selección de rol al registrarse | `presentation/cuenta/login_pantalla.dart`, `presentation/cuenta/cuenta_view_model.dart` |
| Catálogo | Clima, buscador, categorías en orden de aparición, productos disponibles, accesos superiores a ticket/carrito/perfil | `presentation/cliente/cliente_shell.dart`, `presentation/catalogo/catalogo_vista.dart`, `presentation/catalogo/catalogo_view_model.dart` |
| Tarjeta producto | Nombre, categoría, minutos, precio y toque para detalle | `widgets/producto_card.dart` |
| Detalle | Imagen placeholder, tamaños y recargos, leche, extras, notas y botón con precio calculado | `presentation/pedidos/detalle_producto_pantalla.dart`, `domain/entities/linea_pedido.dart` |
| Carrito | Modificar cantidades, ver desglose, elegir En 15/En 30/Otra hora, validar hora mínima y confirmar | `presentation/pedidos/carrito_vista.dart`, `presentation/pedidos/carrito_view_model.dart`, `domain/entities/nuevo_pedido.dart` |
| Ticket | Claim ID, estado, recogida, líneas, total y lectura local | `presentation/pedidos/ticket_pantalla.dart`, `presentation/pedidos/tickets_view_model.dart`, `data/local/ticket_sqlite_repository.dart` |
| Perfil | Correo, rol, tema, pedidos recientes y cerrar sesión | `presentation/perfil/perfil_pantalla.dart` |
| Historial | Pedidos anteriores con fecha, recogida, total y estado; acceso al ticket | `presentation/pedidos/historial_pantalla.dart` |
| Pedidos del personal | Orden por franja, marcar listo, validar manualmente Claim ID, impedir doble entrega o entregar antes de listo | `presentation/personal/personal_shell.dart`, `presentation/personal/personal_view_model.dart`, `data/firestore/firestore_pedidos_repository.dart` |
| Menú del día | Disponibilidad y carga del menú de ejemplo cuando está vacío | `presentation/catalogo/gestion_catalogo_pantalla.dart`, `data/local/catalogo_inicial.dart` |

## Reglas y datos que se han igualado

- El menú de ejemplo conserva los siete productos, nombres, categorías, precios, tiempos e identificadores `p1`–`p7` de V1.
- Las categorías se presentan en el orden de primera aparición, no alfabéticamente.
- Las opciones de personalización y sus recargos corresponden a las de V1.
- El carrito aplica la regla de mínimo 15 minutos y no confirma si está vacío o no tiene franja.
- Un intento fallido de confirmación conserva el carrito y reutiliza el mismo ID en el reintento.
- El Claim ID conserva el patrón `EB-` + los primeros ocho caracteres del ID en mayúsculas.
- El pedido solo puede marcarse entregado si está en estado listo.
- La notificación local aparece cuando el estado cambia a listo.
- El cálculo de clima y su sugerencia de categoría usan temperatura y precipitación como en V1.
- Los tickets confirmados y el historial recibido del servidor se copian localmente; el historial completo permanece consultable sin conexión.

## Diferencias internas permitidas

| V1 (referencia) | V2 (implementación alternativa) | Por qué no cambia el producto |
|---|---|---|
| ViewModels con ChangeNotifier en el código ejecutable original | ViewModels `Notifier` + Riverpod 3.5.0, estados inmutables y providers | Mantiene las mismas acciones, estados y resultados de pantalla |
| `ItemPedido` | `LineaPedido` | Conserva nombre, precio, tamaño, leche, extras, notas, cantidad y subtotal |
| DTO Firestore/SQLite de V1 | DTO propios de V2 | Adaptan el formato sin alterar el ticket que ve el usuario |
| Repositorio de pedidos con respaldo local | Firestore + repositorio SQLite con historial completo | Mismo resultado de consulta offline |
| Contratos y composición V2 | Inyección en `main.dart` | Cambia la organización, no el flujo |

## Inconsistencias detectadas en la fuente V1

Estas notas son importantes para no afirmar algo que el código fuente de V1 no realiza:

1. `docs/alcance.md` declara Riverpod como gestor de estado obligatorio; el código Flutter ejecutable original de V1 usa `ChangeNotifier`/`ListenableBuilder`. V2 adopta Riverpod 3.5.0 y mantiene ViewModels/MVVM. Es una diferencia de implementación que corrige la discrepancia entre el alcance escrito y el código inicial de V1; no cambia los flujos ni resultados visibles.
2. El alcance menciona QR y endulzantes, pero la interfaz ejecutable de V1 solicita el Claim ID mediante un campo de texto y no ofrece un selector de endulzantes. V2 reproduce el comportamiento ejecutable de V1: validación manual del Claim ID y las opciones visibles de tamaño, leche, extras y notas.
3. La especificación excluye un panel administrativo web, aunque la app real de V1 incluye una pantalla móvil limitada de “Menú del día” para cambiar disponibilidad y cargar el menú inicial. V2 conserva esa misma pantalla móvil limitada; no agrega un panel web.

## Implementación Riverpod de V2

V2 usa `NotifierProvider` y estados inmutables. Los ViewModels dejan de extender `ChangeNotifier`; las vistas observan providers y ejecutan sus acciones a través del notifier. `CarritoViewModel` y `TicketsViewModel` usan providers `family` parametrizados por usuario, con constructor para el argumento de familia, conforme a Riverpod 3.

## Verificación pendiente en entorno Flutter

El entorno de trabajo usado para preparar este ZIP no tiene instalado Flutter/Dart. Por eso no se afirma que `flutter analyze`, `flutter test` o una compilación hayan sido ejecutados aquí. La matriz y las inspecciones de código no sustituyen la prueba final en emulador/dispositivo Android. Ejecuta `flutter pub get`, `flutter analyze` y `flutter test` en un equipo con Flutter antes de entregar.

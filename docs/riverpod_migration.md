# Migración de estado de V2 a Riverpod 3

## Motivo

El alcance funcional original de ExpressBites declara Riverpod como gestor de estado. El código ejecutable inicial de V1 utiliza `ChangeNotifier` y `ListenableBuilder`; V2 implementa el requisito de Riverpod sin modificar lo que el usuario observa.

## Decisión

Se usa `flutter_riverpod: 3.5.0`, manteniendo MVVM y Clean Architecture:

- Las vistas son `ConsumerWidget` o `ConsumerStatefulWidget`.
- Los ViewModels extienden `Notifier<T>`.
- Cada estado de pantalla se representa con una clase inmutable `*Estado`.
- Los providers de dependencias exponen contratos y casos de uso del dominio.
- `NotifierProvider.family` separa estado por usuario cuando es necesario.
- Los listeners de streams se cancelan con el ciclo de vida del provider.

## Ejemplo del flujo

```dart
final carritoViewModelProvider = NotifierProvider.family<
  CarritoViewModel,
  CarritoEstado,
  Usuario
>(CarritoViewModel.new);

class CarritoViewModel extends Notifier<CarritoEstado> {
  CarritoViewModel(this.usuario);
  final Usuario usuario;

  @override
  CarritoEstado build() => const CarritoEstado();

  void agregar(LineaPedido linea) {
    state = state.copyWith(
      lineas: List.unmodifiable([...state.lineas, linea]),
    );
  }
}
```

La UI observa el estado y ejecuta acciones por separado:

```dart
final estado = ref.watch(carritoViewModelProvider(usuario));
final acciones = ref.read(carritoViewModelProvider(usuario).notifier);
```

## Consideración de Riverpod 3

Riverpod 3 eliminó las clases `FamilyNotifier` y variantes. Para notifiers escritos manualmente, se usa `Notifier`, se guarda el argumento de familia en el constructor y se deja `build()` sin argumento. La migración oficial documenta ese cambio: https://riverpod.dev/docs/3.0_migration.

## Diferencia permitida frente a V1

La diferencia está en la gestión del estado y ciclo de vida de presentación. No cambia las pantallas, navegación, reglas, validaciones, resultados, persistencia esperada ni alcance funcional definido por V1.

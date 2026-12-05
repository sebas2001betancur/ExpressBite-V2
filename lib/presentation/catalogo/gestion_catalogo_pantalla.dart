import 'package:express_bites/presentation/formato.dart';
import 'package:express_bites/presentation/providers/dependencies_providers.dart';
import 'package:express_bites/presentation/providers/view_models_providers.dart';
import 'package:express_bites/presentation/widgets/estado_vista.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Vista operativa del menú del personal. Las acciones pasan por el ViewModel
/// y los casos de uso; no se crean repositorios ni dependencias en la pantalla.
class GestionCatalogoPantalla extends ConsumerWidget {
  const GestionCatalogoPantalla({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalogo = ref.watch(catalogoViewModelProvider);
    final acciones = ref.read(catalogoViewModelProvider.notifier);
    final enLinea = ref.watch(conexionViewModelProvider);
    final menuInicial = ref.watch(menuInicialProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Menú del día')),
      body: catalogo.cargando
          ? const VistaCargando()
          : Column(
              children: [
                if (!enLinea) const BannerSinConexion(),
                if (catalogo.error != null)
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(
                      catalogo.error!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
                Expanded(
                  child: (catalogo.productos ?? const []).isEmpty
                      ? VistaVacia(
                          icono: Icons.restaurant_menu,
                          mensaje: 'El menú está vacío',
                          accion: 'Cargar menú de ejemplo',
                          alPresionar: catalogo.guardando
                              ? null
                              : () => acciones.cargarMenuInicial(menuInicial),
                        )
                      : ListView(
                          children: [
                            for (final producto in catalogo.productos!)
                              SwitchListTile(
                                title: Text(producto.nombre),
                                subtitle: Text(
                                  '${producto.categoria} · ${formatoDinero(producto.precio)}',
                                ),
                                value: producto.disponible,
                                onChanged: enLinea
                                    ? (disponible) =>
                                          acciones.cambiarDisponibilidad(
                                            producto.id,
                                            disponible,
                                          )
                                    : null,
                              ),
                          ],
                        ),
                ),
              ],
            ),
    );
  }
}

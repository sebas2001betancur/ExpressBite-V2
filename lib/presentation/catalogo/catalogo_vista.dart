import 'package:express_bites/domain/entities/clima.dart';
import 'package:express_bites/domain/entities/producto.dart';
import 'package:express_bites/presentation/clima/clima_view_model.dart';
import 'package:express_bites/presentation/catalogo/catalogo_view_model.dart';
import 'package:express_bites/presentation/providers/view_models_providers.dart';
import 'package:express_bites/presentation/widgets/estado_vista.dart';
import 'package:express_bites/widgets/producto_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CatalogoVista extends ConsumerWidget {
  const CatalogoVista({super.key, required this.onAbrirDetalle});

  final void Function(Producto producto) onAbrirDetalle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalogo = ref.watch(catalogoViewModelProvider);
    final clima = ref.watch(climaViewModelProvider);
    final catalogoActions = ref.read(catalogoViewModelProvider.notifier);
    final climaActions = ref.read(climaViewModelProvider.notifier);

    return Column(
      children: [
        _TarjetaClima(
          clima: clima,
          onFiltrar: catalogoActions.seleccionarCategoria,
          onReintentar: () => climaActions.cargar(),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: TextField(
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Buscar producto',
              border: OutlineInputBorder(),
              isDense: true,
            ),
            onChanged: catalogoActions.buscar,
          ),
        ),
        SizedBox(
          height: 52,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            children: [
              _Chip(
                texto: 'Todas',
                seleccionado: catalogo.categoriaSeleccionada == null,
                onTap: () => catalogoActions.seleccionarCategoria(null),
              ),
              for (final categoria in catalogo.categorias)
                _Chip(
                  texto: categoria,
                  seleccionado: catalogo.categoriaSeleccionada == categoria,
                  onTap: () => catalogoActions.seleccionarCategoria(categoria),
                ),
            ],
          ),
        ),
        Expanded(child: _lista(context, catalogo, catalogoActions.reintentar)),
      ],
    );
  }

  Widget _lista(
    BuildContext context,
    CatalogoEstado estado,
    Future<void> Function() reintentar,
  ) {
    if (estado.cargando) return const VistaCargando();
    final productos = estado.productosFiltrados;
    if (estado.error != null && (estado.productos?.isEmpty ?? true)) {
      return VistaError(mensaje: estado.error!, onReintentar: reintentar);
    }
    if (productos.isEmpty) {
      return const VistaVacia(
        icono: Icons.search_off,
        mensaje: 'No hay productos disponibles',
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 12),
      itemCount: productos.length,
      itemBuilder: (context, indice) {
        final producto = productos[indice];
        return ProductoCard(
          producto: producto,
          onVerDetalle: () => onAbrirDetalle(producto),
        );
      },
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.texto,
    required this.seleccionado,
    required this.onTap,
  });
  final String texto;
  final bool seleccionado;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4),
    child: ChoiceChip(
      label: Text(texto),
      selected: seleccionado,
      onSelected: (_) => onTap(),
    ),
  );
}

class _TarjetaClima extends StatelessWidget {
  const _TarjetaClima({
    required this.clima,
    required this.onFiltrar,
    required this.onReintentar,
  });
  final ClimaEstado clima;
  final ValueChanged<String> onFiltrar;
  final VoidCallback onReintentar;

  @override
  Widget build(BuildContext context) {
    final Widget contenido = switch (clima.estado) {
      EstadoClima.cargando => const ListTile(
        leading: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
        title: Text('Consultando el clima del campus...'),
      ),
      EstadoClima.error => ListTile(
        leading: const Icon(Icons.cloud_off),
        title: Text(clima.error ?? 'No se pudo consultar el clima'),
        trailing: TextButton(
          onPressed: onReintentar,
          child: const Text('Reintentar'),
        ),
      ),
      EstadoClima.listo => _listo(clima.clima!),
    };
    return Card(
      margin: const EdgeInsets.fromLTRB(12, 8, 12, 4),
      child: contenido,
    );
  }

  Widget _listo(Clima actual) => ListTile(
    leading: const Icon(Icons.wb_sunny_outlined),
    title: Text(
      '${actual.temperatura.toStringAsFixed(1)} °C · '
      'lluvia ${actual.lluvia.toStringAsFixed(1)} mm',
    ),
    subtitle: Text('Hoy te recomendamos: ${actual.categoriaSugerida}'),
    trailing: TextButton(
      onPressed: () => onFiltrar(actual.categoriaSugerida),
      child: const Text('Ver'),
    ),
  );
}

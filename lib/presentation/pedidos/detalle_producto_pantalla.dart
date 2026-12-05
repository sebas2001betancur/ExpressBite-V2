import 'package:express_bites/domain/entities/linea_pedido.dart';
import 'package:express_bites/domain/entities/producto.dart';
import 'package:express_bites/presentation/formato.dart';
import 'package:material_ui/material_ui.dart';

/// Pantalla de detalle de V1 conectada a la entidad LíneaPedido de V2.
class DetalleProductoPantalla extends StatefulWidget {
  const DetalleProductoPantalla({
    super.key,
    required this.producto,
    required this.onAgregar,
  });

  final Producto producto;
  final void Function(LineaPedido linea) onAgregar;

  @override
  State<DetalleProductoPantalla> createState() =>
      _DetalleProductoPantallaState();
}

class _DetalleProductoPantallaState extends State<DetalleProductoPantalla> {
  static const _recargoTamano = {
    'Pequeño': 0.0,
    'Mediano': 1000.0,
    'Grande': 2000.0,
  };
  static const _recargoLeche = {
    'Entera': 0.0,
    'Deslactosada': 500.0,
    'Almendras': 1000.0,
  };
  static const _recargoExtra = {'Extra de café': 1500.0, 'Canela': 500.0};

  String? _tamano;
  String? _leche;
  final Set<String> _extras = {};
  final TextEditingController _notas = TextEditingController();

  double get _precio =>
      widget.producto.precio +
      (_recargoTamano[_tamano] ?? 0) +
      (_recargoLeche[_leche] ?? 0) +
      _extras.fold<double>(
        0,
        (suma, extra) => suma + (_recargoExtra[extra] ?? 0),
      );

  @override
  void dispose() {
    _notas.dispose();
    super.dispose();
  }

  void _agregar() {
    if (_tamano == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Selecciona un tamaño antes de continuar'),
        ),
      );
      return;
    }

    widget.onAgregar(
      LineaPedido(
        productoId: widget.producto.id,
        nombre: widget.producto.nombre,
        precio: _precio,
        minutosPreparacion: widget.producto.minutosPreparacion,
        tamano: _tamano!,
        leche: _leche,
        extras: List.unmodifiable(_extras),
        notas: _notas.text.trim(),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final producto = widget.producto;
    final tema = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle del producto')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: tema.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(Icons.restaurant, size: 90),
          ),
          const SizedBox(height: 20),
          Text(producto.nombre, style: tema.textTheme.headlineSmall),
          Text(producto.categoria, style: tema.textTheme.bodyMedium),
          Text(
            formatoDinero(producto.precio),
            style: tema.textTheme.titleLarge,
          ),
          const SizedBox(height: 24),
          Text('Tamaño *', style: tema.textTheme.titleMedium),
          RadioGroup<String>(
            groupValue: _tamano,
            onChanged: (valor) => setState(() => _tamano = valor),
            child: Column(
              children: [
                for (final opcion in _recargoTamano.entries)
                  RadioListTile<String>(
                    value: opcion.key,
                    title: Text(
                      opcion.value == 0
                          ? opcion.key
                          : '${opcion.key} (+${formatoDinero(opcion.value)})',
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text('Tipo de leche', style: tema.textTheme.titleMedium),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: _leche,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Selecciona una opción',
            ),
            items: [
              for (final opcion in _recargoLeche.entries)
                DropdownMenuItem(
                  value: opcion.key,
                  child: Text(
                    opcion.value == 0
                        ? opcion.key
                        : '${opcion.key} (+${formatoDinero(opcion.value)})',
                  ),
                ),
            ],
            onChanged: (valor) => setState(() => _leche = valor),
          ),
          const SizedBox(height: 12),
          for (final opcion in _recargoExtra.entries)
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(opcion.key),
              subtitle: Text('+${formatoDinero(opcion.value)}'),
              value: _extras.contains(opcion.key),
              onChanged: (seleccionado) => setState(() {
                if (seleccionado == true) {
                  _extras.add(opcion.key);
                } else {
                  _extras.remove(opcion.key);
                }
              }),
            ),
          const SizedBox(height: 12),
          TextField(
            controller: _notas,
            maxLines: 3,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Notas del pedido',
              hintText: 'Ej. poca azúcar',
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton.icon(
            onPressed: _agregar,
            icon: const Icon(Icons.add_shopping_cart),
            label: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text('Agregar · ${formatoDinero(_precio)}'),
            ),
          ),
        ),
      ),
    );
  }
}

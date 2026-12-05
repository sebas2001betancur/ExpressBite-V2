import 'package:express_bites/domain/entities/usuario.dart';
import 'package:express_bites/presentation/formato.dart';
import 'package:express_bites/presentation/pedidos/ticket_pantalla.dart';
import 'package:express_bites/presentation/providers/view_models_providers.dart';
import 'package:express_bites/presentation/widgets/estado_vista.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CarritoVista extends ConsumerWidget {
  const CarritoVista({super.key, required this.usuario});

  final Usuario usuario;
  static const _quince = Duration(minutes: 15);
  static const _treinta = Duration(minutes: 30);

  Future<void> _elegirHora(BuildContext context, WidgetRef ref) async {
    final inicial = DateTime.now().add(const Duration(minutes: 20));
    final elegida = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(inicial),
    );
    if (elegida == null || !context.mounted) return;
    final hoy = DateTime.now();
    ref
        .read(carritoViewModelProvider(usuario).notifier)
        .elegirHora(
          DateTime(hoy.year, hoy.month, hoy.day, elegida.hour, elegida.minute),
        );
  }

  Future<void> _confirmar(BuildContext context, WidgetRef ref) async {
    final pedido = await ref
        .read(carritoViewModelProvider(usuario).notifier)
        .confirmar();
    if (pedido == null || !context.mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => TicketPantalla(inicial: pedido, usuario: usuario),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final estado = ref.watch(carritoViewModelProvider(usuario));
    final acciones = ref.read(carritoViewModelProvider(usuario).notifier);
    final enLinea = ref.watch(conexionViewModelProvider);
    final tema = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Tu carrito')),
      body: estado.lineas.isEmpty
          ? const VistaVacia(
              icono: Icons.shopping_cart_outlined,
              mensaje: 'Todavía no has agregado productos',
            )
          : Column(
              children: [
                if (!enLinea)
                  const BannerSinConexion(
                    detalle: 'Sin conexión: tu carrito se conserva, pero confirmar el pedido necesita internet',
                  ),
                Expanded(
                  child: ListView.builder(
                    itemCount: estado.lineas.length,
                    itemBuilder: (context, indice) {
                      final linea = estado.lineas[indice];
                      final detalles = [
                        if (linea.descripcion.isNotEmpty) linea.descripcion,
                        if (linea.notas.isNotEmpty) 'Notas: ${linea.notas}',
                        formatoDinero(linea.subtotal),
                      ];
                      return ListTile(
                        title: Text(linea.nombre),
                        subtitle: Text(detalles.join('\n')),
                        isThreeLine: true,
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: 'Quitar uno',
                              icon: const Icon(Icons.remove_circle_outline),
                              onPressed: () =>
                                  acciones.cambiarCantidad(indice, -1),
                            ),
                            Text('${linea.cantidad}'),
                            IconButton(
                              tooltip: 'Agregar uno',
                              icon: const Icon(Icons.add_circle_outline),
                              onPressed: () =>
                                  acciones.cambiarCantidad(indice, 1),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Franja de recogida (Pick & Go)',
                          style: tema.textTheme.titleSmall,
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          children: [
                            ChoiceChip(
                              label: const Text('En 15 min'),
                              selected: estado.atajo == _quince,
                              onSelected: (_) => acciones.elegirAtajo(_quince),
                            ),
                            ChoiceChip(
                              label: const Text('En 30 min'),
                              selected: estado.atajo == _treinta,
                              onSelected: (_) => acciones.elegirAtajo(_treinta),
                            ),
                            ActionChip(
                              avatar: const Icon(Icons.access_time),
                              label: Text(
                                estado.horaFija == null
                                    ? 'Otra hora'
                                    : 'A las ${formatoHora(estado.horaFija!)}',
                              ),
                              onPressed: () => _elegirHora(context, ref),
                            ),
                          ],
                        ),
                        if (estado.error != null) ...[
                          const SizedBox(height: 8),
                          Text(
                            estado.error!,
                            style: TextStyle(color: tema.colorScheme.error),
                          ),
                        ],
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Total'),
                            Text(
                              formatoDinero(estado.total),
                              style: tema.textTheme.titleLarge,
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: !enLinea || estado.confirmando
                              ? null
                              : () => _confirmar(context, ref),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Text(
                              estado.confirmando
                                  ? 'Enviando...'
                                  : 'Confirmar pedido',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

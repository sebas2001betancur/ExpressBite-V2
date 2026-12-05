import 'package:express_bites/domain/entities/estado_pedido.dart';
import 'package:express_bites/domain/entities/pedido.dart';
import 'package:express_bites/domain/entities/usuario.dart';
import 'package:express_bites/presentation/formato.dart';
import 'package:express_bites/presentation/providers/view_models_providers.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TicketPantalla extends ConsumerWidget {
  const TicketPantalla({
    super.key,
    required this.inicial,
    required this.usuario,
  });

  final Pedido inicial;
  final Usuario usuario;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final seguimiento = ref.watch(ticketsViewModelProvider(usuario));
    final pedido = seguimiento.buscar(inicial.id) ?? inicial;
    final tema = Theme.of(context);
    final listo = pedido.estado == EstadoPedido.listo;
    return Scaffold(
      appBar: AppBar(title: const Text('Ticket digital')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Icon(
                    listo ? Icons.notifications_active : Icons.check_circle,
                    color: Colors.green,
                    size: 56,
                  ),
                  const SizedBox(height: 12),
                  const Text('Claim ID'),
                  SelectableText(
                    pedido.claimId,
                    style: tema.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Chip(label: Text(pedido.estado.etiqueta)),
                  if (pedido.pendiente || seguimiento.esCopiaLocal)
                    const Text('Pendiente de enviar al servidor'),
                  const SizedBox(height: 8),
                  Text(
                    'Recogida: ${formatoHora(pedido.franja)} · ${formatoFecha(pedido.franja)}',
                  ),
                  const Divider(height: 32),
                  for (final linea in pedido.lineas)
                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      title: Text('${linea.cantidad} × ${linea.nombre}'),
                      subtitle: Text(
                        [
                          linea.descripcion,
                          if (linea.notas.isNotEmpty) 'Notas: ${linea.notas}',
                        ].join('\n'),
                      ),
                      trailing: Text(formatoDinero(linea.subtotal)),
                    ),
                  const Divider(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total'),
                      Text(
                        formatoDinero(pedido.total),
                        style: tema.textTheme.titleLarge,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Muestra este código en la barra. El ticket queda guardado en tu teléfono y puedes abrirlo sin internet.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

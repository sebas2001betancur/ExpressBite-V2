import 'package:express_bites/domain/entities/usuario.dart';
import 'package:express_bites/presentation/formato.dart';
import 'package:express_bites/presentation/pedidos/ticket_pantalla.dart';
import 'package:express_bites/presentation/providers/view_models_providers.dart';
import 'package:express_bites/presentation/widgets/estado_vista.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/**class HistorialPantalla extends ConsumerWidget {
  const HistorialPantalla({super.key, required this.usuario});

  final Usuario usuario;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final seguimiento = ref.watch(ticketsViewModelProvider(usuario));
    final lista = seguimiento.historial;
    return Scaffold(
      appBar: AppBar(title: const Text('Pedidos recientes')),
      body: seguimiento.cargando
          ? const VistaCargando()
          : seguimiento.error != null && lista.isEmpty
              ? VistaError(mensaje: seguimiento.error!)
              : lista.isEmpty
                  ? const VistaVacia(icono: Icons.history, mensaje: 'Todavía no tienes pedidos')
                  : ListView.builder(
                      itemCount: lista.length,
                      itemBuilder: (context, indice) {
                        final pedido = lista[indice];
                        return ListTile(
                          leading: const Icon(Icons.receipt_long),
                          title: Text('${pedido.claimId} · ${formatoDinero(pedido.total)}'),
                          subtitle: Text(
                            '${formatoFecha(pedido.creadoEn)} · recogida '
                            '${formatoHora(pedido.franja)} · ${pedido.estado.etiqueta}',
                          ),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => TicketPantalla(inicial: pedido, usuario: usuario),
                            ),
                          ),
                        );
                      },
                    ),
    );
  }
}
**/

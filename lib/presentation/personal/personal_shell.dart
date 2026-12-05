import 'package:express_bites/domain/entities/estado_pedido.dart';
import 'package:express_bites/domain/entities/pedido.dart';
import 'package:express_bites/domain/entities/usuario.dart';
import 'package:express_bites/presentation/catalogo/gestion_catalogo_pantalla.dart';
import 'package:express_bites/presentation/formato.dart';
import 'package:express_bites/presentation/perfil/perfil_pantalla.dart';
import 'package:express_bites/presentation/providers/view_models_providers.dart';
import 'package:express_bites/presentation/widgets/estado_vista.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PersonalShell extends ConsumerWidget {
  const PersonalShell({super.key, required this.usuario});

  final Usuario usuario;

  Future<void> _validarCodigo(BuildContext context, WidgetRef ref) async {
    final controller = TextEditingController();
    String? codigo;
    try {
      codigo = await showDialog<String>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Validar Claim ID'),
          content: TextField(
            controller: controller,
            autofocus: true,
            textCapitalization: TextCapitalization.characters,
            decoration: const InputDecoration(hintText: 'EB-XXXXXXXX'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, controller.text),
              child: const Text('Entregar'),
            ),
          ],
        ),
      );
    } finally {
      controller.dispose();
    }
    if (codigo == null || codigo.trim().isEmpty || !context.mounted) return;
    final exito = await ref
        .read(personalViewModelProvider.notifier)
        .validar(codigo);
    if (!context.mounted) return;
    final error = ref.read(personalViewModelProvider).error;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          exito
              ? 'Pedido ${codigo.trim().toUpperCase()} entregado'
              : (error ?? 'No se pudo validar el pedido'),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final estado = ref.watch(personalViewModelProvider);
    final enLinea = ref.watch(conexionViewModelProvider);
    final pedidos = estado.pedidos ?? const <Pedido>[];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pedidos entrantes'),
        actions: [
          IconButton(
            tooltip: 'Menú',
            icon: const Icon(Icons.restaurant_menu),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const GestionCatalogoPantalla(),
              ),
            ),
          ),
          IconButton(
            tooltip: 'Mi perfil',
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => PerfilPantalla(usuario: usuario),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: enLinea ? () => _validarCodigo(context, ref) : null,
        icon: const Icon(Icons.qr_code_2),
        label: const Text('Validar código'),
      ),
      body: Column(
        children: [
          if (!enLinea)
            const BannerSinConexion(
              detalle: 'Sin conexión: la consulta está limitada a los datos disponibles.',
            ),
          if (estado.error != null)
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                estado.error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          Expanded(
            child: estado.cargando
                ? const VistaCargando()
                : pedidos.isEmpty
                ? const VistaVacia(
                    icono: Icons.inbox_outlined,
                    mensaje: 'No hay pedidos activos',
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 88),
                    itemCount: pedidos.length,
                    itemBuilder: (context, indice) =>
                        _tarjeta(context, ref, pedidos[indice]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _tarjeta(BuildContext context, WidgetRef ref, Pedido pedido) {
    final enPreparacion = pedido.estado == EstadoPedido.pendiente;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${formatoHora(pedido.franja)} · ${pedido.claimId}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Chip(label: Text(pedido.estado.etiqueta)),
              ],
            ),
            for (final linea in pedido.lineas)
              Text(
                '${linea.cantidad} × ${linea.nombre} (${linea.descripcion})${linea.notas.isEmpty ? '' : ' · ${linea.notas}'}',
              ),
            if (pedido.pendiente) const Text('(sin enviar)'),
            Align(
              alignment: Alignment.centerRight,
              child: enPreparacion
                  ? FilledButton(
                      onPressed: () => ref
                          .read(personalViewModelProvider.notifier)
                          .marcarListo(pedido.id),
                      child: const Text('Marcar listo'),
                    )
                  : OutlinedButton(
                      onPressed: () => _validarCodigo(context, ref),
                      child: const Text('Entregar con código'),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

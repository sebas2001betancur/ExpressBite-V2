import 'package:express_bites/domain/entities/producto.dart';
import 'package:express_bites/domain/entities/usuario.dart';
import 'package:express_bites/presentation/catalogo/catalogo_vista.dart';
import 'package:express_bites/presentation/pedidos/carrito_vista.dart';
import 'package:express_bites/presentation/pedidos/detalle_producto_pantalla.dart';
import 'package:express_bites/presentation/pedidos/ticket_pantalla.dart';
import 'package:express_bites/presentation/perfil/perfil_pantalla.dart';
import 'package:express_bites/presentation/providers/view_models_providers.dart';
import 'package:express_bites/presentation/widgets/estado_vista.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Navegación del cliente. El estado de catálogo, carrito y tickets se obtiene
/// mediante providers; la vista no crea ni destruye ViewModels manualmente.
class ClienteShell extends ConsumerWidget {
  const ClienteShell({super.key, required this.usuario});

  final Usuario usuario;

  void _abrirDetalle(BuildContext context, WidgetRef ref, Producto producto) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetalleProductoPantalla(
          producto: producto,
          onAgregar: (linea) => ref
              .read(carritoViewModelProvider(usuario).notifier)
              .agregar(linea),
        ),
      ),
    );
  }

  void _abrirCarrito(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CarritoVista(usuario: usuario)),
    );
  }

  void _abrirTicketActivo(BuildContext context, WidgetRef ref) {
    final tickets = ref.read(ticketsViewModelProvider(usuario));
    final activo = tickets.ticketActivo;
    if (activo == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No tienes un pedido en curso')),
      );
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TicketPantalla(inicial: activo, usuario: usuario),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final carrito = ref.watch(carritoViewModelProvider(usuario));
    ref.watch(ticketsViewModelProvider(usuario));
    final conexion = ref.watch(conexionViewModelProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('ExpressBites'),
        actions: [
          IconButton(
            tooltip: 'Ticket activo',
            icon: const Icon(Icons.receipt_long),
            onPressed: () => _abrirTicketActivo(context, ref),
          ),
          IconButton(
            tooltip: 'Carrito',
            onPressed: () => _abrirCarrito(context),
            icon: Badge(
              isLabelVisible: carrito.cantidad > 0,
              label: Text('${carrito.cantidad}'),
              child: const Icon(Icons.shopping_cart),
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
      body: SafeArea(
        child: Column(
          children: [
            if (!conexion) const BannerSinConexion(),
            Expanded(
              child: CatalogoVista(
                onAbrirDetalle: (producto) =>
                    _abrirDetalle(context, ref, producto),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

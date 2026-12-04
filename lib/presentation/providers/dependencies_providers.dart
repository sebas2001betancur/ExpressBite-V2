import 'package:express_bites/app/dependencias.dart';
import 'package:express_bites/domain/entities/producto.dart';
import 'package:express_bites/domain/repositories/clima_repository.dart';
import 'package:express_bites/domain/repositories/conectividad_repository.dart';
import 'package:express_bites/domain/repositories/cuenta_repository.dart';
import 'package:express_bites/domain/repositories/notificador.dart';
import 'package:express_bites/domain/repositories/preferencias_repository.dart';
import 'package:express_bites/domain/repositories/pedidos_repository.dart';
import 'package:express_bites/domain/repositories/ticket_local_repository.dart';
import 'package:express_bites/domain/repositories/catalogo_repository.dart';
import 'package:express_bites/domain/usecases/cambiar_disponibilidad.dart';
import 'package:express_bites/domain/usecases/cargar_menu_inicial.dart';
import 'package:express_bites/domain/usecases/confirmar_pedido.dart';
import 'package:express_bites/domain/usecases/leer_tickets_locales.dart';
import 'package:express_bites/domain/usecases/marcar_pedido_listo.dart';
import 'package:express_bites/domain/usecases/observar_catalogo.dart';
import 'package:express_bites/domain/usecases/observar_mis_pedidos.dart';
import 'package:express_bites/domain/usecases/observar_pedidos_entrantes.dart';
import 'package:express_bites/domain/usecases/obtener_clima.dart';
import 'package:express_bites/domain/usecases/reemplazar_tickets_locales.dart';
import 'package:express_bites/domain/usecases/validar_entrega.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Punto de entrada de las dependencias externas. La app real las configura
/// en main.dart; las pruebas pueden reemplazarlas mediante ProviderContainer.
/**final dependenciasProvider = Provider<Dependencias>(
  (ref) => throw StateError('Dependencias no configuradas en ProviderScope'),
);

final cuentaRepositoryProvider = Provider<CuentaRepository>(
  (ref) => ref.watch(dependenciasProvider).cuenta,
);
final catalogoRepositoryProvider = Provider<CatalogoRepository>(
  (ref) => ref.watch(dependenciasProvider).catalogo,
);
final pedidosRepositoryProvider = Provider<PedidosRepository>(
  (ref) => ref.watch(dependenciasProvider).pedidos,
);
final ticketsRepositoryProvider = Provider<TicketLocalRepository>(
  (ref) => ref.watch(dependenciasProvider).tickets,
);
final preferenciasRepositoryProvider = Provider<PreferenciasRepository>(
  (ref) => ref.watch(dependenciasProvider).preferencias,
);
final climaRepositoryProvider = Provider<ClimaRepository>(
  (ref) => ref.watch(dependenciasProvider).clima,
);
final conectividadRepositoryProvider = Provider<ConectividadRepository>(
  (ref) => ref.watch(dependenciasProvider).conectividad,
);
final notificadorProvider = Provider<Notificador>(
  (ref) => ref.watch(dependenciasProvider).notificador,
);
final menuInicialProvider = Provider<List<Producto>>(
  (ref) => ref.watch(dependenciasProvider).menuInicial,
);

final observarCatalogoProvider = Provider<ObservarCatalogo>(
  (ref) => ObservarCatalogo(ref.watch(catalogoRepositoryProvider)),
);
final cambiarDisponibilidadProvider = Provider<CambiarDisponibilidad>(
  (ref) => CambiarDisponibilidad(ref.watch(catalogoRepositoryProvider)),
);
final cargarMenuInicialProvider = Provider<CargarMenuInicial>(
  (ref) => CargarMenuInicial(ref.watch(catalogoRepositoryProvider)),
);
final confirmarPedidoProvider = Provider<ConfirmarPedido>(
  (ref) => ConfirmarPedido(
    ref.watch(pedidosRepositoryProvider),
    ref.watch(ticketsRepositoryProvider),
  ),
);
final observarMisPedidosProvider = Provider<ObservarMisPedidos>(
  (ref) => ObservarMisPedidos(ref.watch(pedidosRepositoryProvider)),
);
final leerTicketsLocalesProvider = Provider<LeerTicketsLocales>(
  (ref) => LeerTicketsLocales(ref.watch(ticketsRepositoryProvider)),
);
final reemplazarTicketsLocalesProvider = Provider<ReemplazarTicketsLocales>(
  (ref) => ReemplazarTicketsLocales(ref.watch(ticketsRepositoryProvider)),
);
final observarPedidosEntrantesProvider = Provider<ObservarPedidosEntrantes>(
  (ref) => ObservarPedidosEntrantes(ref.watch(pedidosRepositoryProvider)),
);
final marcarPedidoListoProvider = Provider<MarcarPedidoListo>(
  (ref) => MarcarPedidoListo(ref.watch(pedidosRepositoryProvider)),
);
final validarEntregaProvider = Provider<ValidarEntrega>(
  (ref) => ValidarEntrega(ref.watch(pedidosRepositoryProvider)),
);
final obtenerClimaProvider = Provider<ObtenerClima>(
  (ref) => ObtenerClima(ref.watch(climaRepositoryProvider)),
);
**/

import 'package:express_bites/domain/entities/producto.dart';
import 'package:express_bites/domain/repositories/catalogo_repository.dart';
import 'package:express_bites/domain/repositories/clima_repository.dart';
import 'package:express_bites/domain/repositories/conectividad_repository.dart';
import 'package:express_bites/domain/repositories/cuenta_repository.dart';
import 'package:express_bites/domain/repositories/notificador.dart';
import 'package:express_bites/domain/repositories/pedidos_repository.dart';
import 'package:express_bites/domain/repositories/preferencias_repository.dart';
import 'package:express_bites/domain/repositories/ticket_local_repository.dart';

/// Todo lo que la app necesita, como contratos. Quien arma la app (main.dart
/// o una prueba) decide qué implementación entra en cada uno.
class Dependencias {
  const Dependencias({
    required this.cuenta,
    required this.catalogo,
    required this.pedidos,
    required this.tickets,
    required this.preferencias,
    required this.clima,
    required this.conectividad,
    required this.notificador,
    this.menuInicial = const [],
  });

  final CuentaRepository cuenta;
  final CatalogoRepository catalogo;
  final PedidosRepository pedidos;
  final TicketLocalRepository tickets;
  final PreferenciasRepository preferencias;
  final ClimaRepository clima;
  final ConectividadRepository conectividad;
  final Notificador notificador;
  final List<Producto> menuInicial;
}

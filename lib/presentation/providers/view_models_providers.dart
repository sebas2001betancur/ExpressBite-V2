import 'package:express_bites/domain/entities/usuario.dart';
import 'package:express_bites/domain/repositories/preferencias_repository.dart';
import 'package:express_bites/presentation/catalogo/catalogo_view_model.dart';
import 'package:express_bites/presentation/clima/clima_view_model.dart';
import 'package:express_bites/presentation/conexion/conexion_view_model.dart';
import 'package:express_bites/presentation/cuenta/cuenta_view_model.dart';
import 'package:express_bites/presentation/pedidos/carrito_view_model.dart';
import 'package:express_bites/presentation/pedidos/tickets_view_model.dart';
import 'package:express_bites/presentation/personal/personal_view_model.dart';
import 'package:express_bites/presentation/tema/tema_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Los ViewModels son Notifiers: exponen estado inmutable y acciones, mientras
/// Riverpod resuelve sus dependencias y controla su ciclo de vida.
/**final cuentaViewModelProvider =
    NotifierProvider<CuentaViewModel, CuentaEstado>(CuentaViewModel.new);
final temaViewModelProvider =
    NotifierProvider<TemaViewModel, ModoTema>(TemaViewModel.new);
final conexionViewModelProvider =
    NotifierProvider<ConexionViewModel, bool>(ConexionViewModel.new);
final catalogoViewModelProvider =
    NotifierProvider<CatalogoViewModel, CatalogoEstado>(CatalogoViewModel.new);
final climaViewModelProvider =
    NotifierProvider<ClimaViewModel, ClimaEstado>(ClimaViewModel.new);
final personalViewModelProvider =
    NotifierProvider<PersonalViewModel, PersonalEstado>(PersonalViewModel.new);
final carritoViewModelProvider = NotifierProvider.family<
    CarritoViewModel,
    CarritoEstado,
    Usuario
  >(CarritoViewModel.new);
final ticketsViewModelProvider = NotifierProvider.family<
    TicketsViewModel,
    TicketsEstado,
    Usuario
  >(TicketsViewModel.new);
**/

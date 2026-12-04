import 'package:express_bites/domain/entities/pedido.dart';
import 'package:express_bites/domain/repositories/ticket_local_repository.dart';

/// Lee el historial local del cliente, usado como respaldo sin conexión.
/**class LeerTicketsLocales {
  const LeerTicketsLocales(this._repository);

  final TicketLocalRepository _repository;

  Future<List<Pedido>> call(String uid) => _repository.leerTodos(uid);
}**/

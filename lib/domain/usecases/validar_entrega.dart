import 'package:express_bites/domain/failures/falla.dart';
import 'package:express_bites/domain/repositories/pedidos_repository.dart';

/**class ValidarEntrega {
  const ValidarEntrega(this._repository);

  final PedidosRepository _repository;

  Future<void> call(String claimId) {
    final limpio = claimId.trim().toUpperCase();
    if (limpio.isEmpty) throw const Falla('claim-vacio');
    return _repository.validarEntrega(limpio);
  }
}
**/

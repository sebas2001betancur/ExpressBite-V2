import 'package:express_bites/domain/repositories/preferencias_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

/**class PreferenciasShared implements PreferenciasRepository {
  static const _claveTema = 'modo_tema';

  @override
  Future<ModoTema> leerTema() async {
    final preferencias = await SharedPreferences.getInstance();
    final guardado = preferencias.getString(_claveTema);
    return ModoTema.values.firstWhere(
      (modo) => modo.name == guardado,
      orElse: () => ModoTema.sistema,
    );
  }

  @override
  Future<void> guardarTema(ModoTema modo) async {
    final preferencias = await SharedPreferences.getInstance();
    await preferencias.setString(_claveTema, modo.name);
  }
}**/

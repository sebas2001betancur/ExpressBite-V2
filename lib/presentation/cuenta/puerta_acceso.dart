import 'package:express_bites/domain/entities/rol.dart';
import 'package:express_bites/presentation/cliente/cliente_shell.dart';
import 'package:express_bites/presentation/cuenta/login_pantalla.dart';
import 'package:express_bites/presentation/personal/personal_shell.dart';
import 'package:express_bites/presentation/providers/view_models_providers.dart';
import 'package:express_bites/presentation/widgets/estado_vista.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Decide qué vista mostrar a partir de la sesión y el rol del usuario.
/**class PuertaAcceso extends ConsumerWidget {
  const PuertaAcceso({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cuenta = ref.watch(cuentaViewModelProvider);
    if (cuenta.esperando) {
      return const Scaffold(body: VistaCargando());
    }

    final usuario = cuenta.usuario;
    if (usuario == null) return const LoginPantalla();

    if (usuario.rol == Rol.personal) {
      return PersonalShell(key: ValueKey(usuario.uid), usuario: usuario);
    }
    return ClienteShell(key: ValueKey(usuario.uid), usuario: usuario);
  }
}
**/

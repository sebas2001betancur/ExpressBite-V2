import 'package:express_bites/domain/entities/rol.dart';
import 'package:express_bites/domain/entities/usuario.dart';
import 'package:express_bites/presentation/pedidos/historial_pantalla.dart';
import 'package:express_bites/presentation/providers/view_models_providers.dart';
import 'package:express_bites/presentation/tema/tema_view_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PerfilPantalla extends ConsumerWidget {
  const PerfilPantalla({super.key, required this.usuario});

  final Usuario usuario;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final modo = ref.watch(temaViewModelProvider);
    final temaVm = ref.read(temaViewModelProvider.notifier);
    return Scaffold(
      appBar: AppBar(title: const Text('Mi perfil')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const CircleAvatar(radius: 44, child: Icon(Icons.person, size: 48)),
          const SizedBox(height: 24),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.email_outlined),
                  title: const Text('Correo electrónico'),
                  subtitle: Text(usuario.correo),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.badge_outlined),
                  title: const Text('Tipo de cuenta'),
                  subtitle: Text(
                    usuario.rol == Rol.cliente
                        ? 'Cliente'
                        : 'Personal de barra',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text('Tema de la app', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          SegmentedButton<ThemeMode>(
            segments: const [
              ButtonSegment(
                value: ThemeMode.light,
                label: Text('Claro'),
                icon: Icon(Icons.light_mode),
              ),
              ButtonSegment(value: ThemeMode.system, label: Text('Sistema')),
              ButtonSegment(
                value: ThemeMode.dark,
                label: Text('Oscuro'),
                icon: Icon(Icons.dark_mode),
              ),
            ],
            selected: {modo.themeMode},
            onSelectionChanged: (seleccion) => temaVm.cambiar(seleccion.first),
          ),
          const SizedBox(height: 24),
          if (usuario.rol == Rol.cliente)
            FilledButton.icon(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => HistorialPantalla(usuario: usuario),
                ),
              ),
              icon: const Icon(Icons.history),
              label: const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text('Pedidos recientes'),
              ),
            ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () async {
              Navigator.popUntil(context, (ruta) => ruta.isFirst);
              await ref.read(cuentaViewModelProvider.notifier).salir();
            },
            icon: const Icon(Icons.logout),
            label: const Text('Cerrar sesión'),
          ),
        ],
      ),
    );
  }
}

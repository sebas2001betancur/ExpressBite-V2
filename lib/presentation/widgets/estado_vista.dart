import 'package:material_ui/material_ui.dart';

/// Los cuatro estados que toda pantalla con datos remotos debe resolver.
/**class VistaCargando extends StatelessWidget {
  const VistaCargando({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}

class VistaVacia extends StatelessWidget {
  const VistaVacia({
    super.key,
    required this.icono,
    required this.mensaje,
    this.accion,
    this.alPresionar,
  });

  final IconData icono;
  final String mensaje;
  final String? accion;
  final VoidCallback? alPresionar;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icono, size: 56),
            const SizedBox(height: 12),
            Text(mensaje, textAlign: TextAlign.center),
            if (accion != null) ...[
              const SizedBox(height: 12),
              FilledButton(
                onPressed: alPresionar,
                child: Text(accion!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class VistaError extends StatelessWidget {
  const VistaError({super.key, required this.mensaje, this.onReintentar});

  final String mensaje;
  final VoidCallback? onReintentar;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              size: 56,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 12),
            Text(mensaje, textAlign: TextAlign.center),
            if (onReintentar != null) ...[
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: onReintentar,
                icon: const Icon(Icons.refresh),
                label: const Text('Reintentar'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class BannerSinConexion extends StatelessWidget {
  const BannerSinConexion({super.key, this.detalle});

  final String? detalle;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      color: colores.errorContainer,
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          Icon(Icons.wifi_off, size: 18, color: colores.onErrorContainer),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              detalle ?? 'Sin conexión: mostrando lo último guardado en el teléfono',
              style: TextStyle(color: colores.onErrorContainer),
            ),
          ),
        ],
      ),
    );
  }
}

**/

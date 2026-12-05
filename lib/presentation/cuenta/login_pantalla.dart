import 'package:express_bites/domain/entities/rol.dart';
import 'package:express_bites/presentation/providers/view_models_providers.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginPantalla extends ConsumerStatefulWidget {
  const LoginPantalla({super.key});

  @override
  ConsumerState<LoginPantalla> createState() => _LoginPantallaState();
}

class _LoginPantallaState extends ConsumerState<LoginPantalla> {
  final _formKey = GlobalKey<FormState>();
  final _correo = TextEditingController();
  final _clave = TextEditingController();
  bool _registro = false;
  Rol _rol = Rol.cliente;

  @override
  void dispose() {
    _correo.dispose();
    _clave.dispose();
    super.dispose();
  }

  Future<void> _enviar() async {
    if (!_formKey.currentState!.validate()) return;
    await ref
        .read(cuentaViewModelProvider.notifier)
        .enviar(
          registro: _registro,
          correo: _correo.text,
          clave: _clave.text,
          rol: _rol,
        );
  }

  @override
  Widget build(BuildContext context) {
    final cuenta = ref.watch(cuentaViewModelProvider);
    final tema = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 430),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Icon(
                      Icons.local_cafe,
                      size: 84,
                      color: tema.colorScheme.primary,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'ExpressBites',
                      textAlign: TextAlign.center,
                      style: tema.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Pick & Go',
                      textAlign: TextAlign.center,
                      style: tema.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 24),
                    SegmentedButton<bool>(
                      segments: const [
                        ButtonSegment(value: false, label: Text('Ingresar')),
                        ButtonSegment(value: true, label: Text('Crear cuenta')),
                      ],
                      selected: {_registro},
                      onSelectionChanged: (seleccion) =>
                          setState(() => _registro = seleccion.first),
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: _correo,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        labelText: 'Correo electrónico',
                        prefixIcon: Icon(Icons.email_outlined),
                        border: OutlineInputBorder(),
                      ),
                      validator: (valor) {
                        final correo = valor?.trim() ?? '';
                        if (correo.isEmpty) return 'Ingresa tu correo';
                        if (!correo.contains('@') || !correo.contains('.'))
                          return 'El correo no tiene un formato válido';
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _clave,
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: 'Contraseña',
                        prefixIcon: Icon(Icons.lock_outline),
                        border: OutlineInputBorder(),
                      ),
                      validator: (valor) {
                        if (valor == null || valor.isEmpty)
                          return 'Ingresa tu contraseña';
                        if (valor.length < 6)
                          return 'La contraseña necesita al menos 6 caracteres';
                        return null;
                      },
                    ),
                    if (_registro) ...[
                      const SizedBox(height: 20),
                      Text('Tipo de cuenta', style: tema.textTheme.titleSmall),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: [
                          ChoiceChip(
                            label: const Text('Cliente'),
                            selected: _rol == Rol.cliente,
                            onSelected: (_) =>
                                setState(() => _rol = Rol.cliente),
                          ),
                          ChoiceChip(
                            label: const Text('Personal de barra'),
                            selected: _rol == Rol.personal,
                            onSelected: (_) =>
                                setState(() => _rol = Rol.personal),
                          ),
                        ],
                      ),
                    ],
                    if (cuenta.error != null) ...[
                      const SizedBox(height: 16),
                      Text(
                        cuenta.error!,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: tema.colorScheme.error),
                      ),
                    ],
                    const SizedBox(height: 24),
                    FilledButton.icon(
                      onPressed: cuenta.ocupado ? null : _enviar,
                      icon: const Icon(Icons.login),
                      label: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Text(
                          cuenta.ocupado
                              ? 'Un momento...'
                              : (_registro ? 'Crear cuenta' : 'Ingresar'),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

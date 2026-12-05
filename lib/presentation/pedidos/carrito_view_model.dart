import 'package:express_bites/domain/entities/linea_pedido.dart';
import 'package:express_bites/domain/entities/nuevo_pedido.dart';
import 'package:express_bites/domain/entities/pedido.dart';
import 'package:express_bites/domain/entities/usuario.dart';
import 'package:express_bites/presentation/mensajes_falla.dart';
import 'package:express_bites/presentation/providers/dependencies_providers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/**@immutable
class CarritoEstado {
  const CarritoEstado({
    this.lineas = const [],
    this.atajo,
    this.horaFija,
    this.error,
    this.confirmando = false,
  });

  final List<LineaPedido> lineas;
  final Duration? atajo;
  final DateTime? horaFija;
  final String? error;
  final bool confirmando;

  DateTime? get franja => horaFija;
  int get cantidad => lineas.fold(0, (suma, linea) => suma + linea.cantidad);
  double get total => lineas.fold(0, (suma, linea) => suma + linea.subtotal);

  CarritoEstado copyWith({
    List<LineaPedido>? lineas,
    Duration? atajo,
    bool limpiarAtajo = false,
    DateTime? horaFija,
    bool limpiarHora = false,
    String? error,
    bool limpiarError = false,
    bool? confirmando,
  }) => CarritoEstado(
    lineas: lineas ?? this.lineas,
    atajo: limpiarAtajo ? null : (atajo ?? this.atajo),
    horaFija: limpiarHora ? null : (horaFija ?? this.horaFija),
    error: limpiarError ? null : (error ?? this.error),
    confirmando: confirmando ?? this.confirmando,
  );
}

/// ViewModel ligado a la sesión mediante family: cada usuario tiene su propio
/// carrito, sin estado global compartido accidentalmente entre cuentas.
class CarritoViewModel extends Notifier<CarritoEstado> {
  CarritoViewModel(this._usuario);

  final Usuario _usuario;
  String? _idEnCurso;

  @override
  CarritoEstado build() {
    ref.watch(confirmarPedidoProvider);
    return const CarritoEstado();
  }

  void agregar(LineaPedido linea) {
    state = state.copyWith(
      lineas: [...state.lineas, linea],
      limpiarError: true,
    );
  }

  void cambiarCantidad(int indice, int delta) {
    if (indice < 0 || indice >= state.lineas.length) return;
    final nuevas = [...state.lineas];
    final nuevaCantidad = nuevas[indice].cantidad + delta;
    if (nuevaCantidad <= 0) {
      nuevas.removeAt(indice);
    } else {
      nuevas[indice] = nuevas[indice].conCantidad(nuevaCantidad);
    }
    state = state.copyWith(lineas: List.unmodifiable(nuevas), limpiarError: true);
  }

  void quitar(int indice) {
    if (indice < 0 || indice >= state.lineas.length) return;
    final nuevas = [...state.lineas]..removeAt(indice);
    state = state.copyWith(lineas: List.unmodifiable(nuevas), limpiarError: true);
  }

  void elegirAtajo(Duration duracion) {
    state = state.copyWith(
      atajo: duracion,
      limpiarHora: true,
      limpiarError: true,
    );
  }

  void elegirHora(DateTime hora) {
    state = state.copyWith(
      horaFija: hora,
      limpiarAtajo: true,
      limpiarError: true,
    );
  }

  void elegirFranja(DateTime hora) => elegirHora(hora);

  Future<Pedido?> confirmar() async {
    if (state.confirmando) return null;
    if (state.lineas.isEmpty) {
      state = state.copyWith(error: 'Tu carrito está vacío');
      return null;
    }

    final ahora = DateTime.now();
    final recogida = state.atajo != null
        ? ahora.add(state.atajo!)
        : state.horaFija;
    if (recogida == null) {
      state = state.copyWith(error: 'Elige una franja de recogida');
      return null;
    }

    final NuevoPedido nuevo;
    try {
      nuevo = NuevoPedido(
        lineas: state.lineas,
        franja: recogida,
        ahora: ahora,
      );
    } catch (error) {
      state = state.copyWith(error: mensajeDeFalla(error));
      return null;
    }

    state = state.copyWith(confirmando: true, limpiarError: true);
    try {
      final confirmar = ref.read(confirmarPedidoProvider);
      final id = _idEnCurso ??= confirmar.nuevoId();
      final pedido = await confirmar(_usuario, nuevo, id: id);
      //aca se estaria preparando los datos y delegando la confirmacion
      if (!ref.mounted) return pedido;
      state = const CarritoEstado();
      _idEnCurso = null;
      return pedido;
    } catch (error) {
      if (!ref.mounted) return null;
      state = state.copyWith(error: mensajeDeFalla(error));
      return null;
    } finally {
      if (ref.mounted) state = state.copyWith(confirmando: false);
    }
  }
}
*/

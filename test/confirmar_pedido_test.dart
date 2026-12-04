import 'package:express_bites/domain/entities/linea_pedido.dart';
import 'package:express_bites/domain/entities/nuevo_pedido.dart';
import 'package:express_bites/domain/entities/rol.dart';
import 'package:express_bites/domain/entities/usuario.dart';
import 'package:express_bites/domain/usecases/confirmar_pedido.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes/pedidos_en_memoria.dart';

void main() {
  const usuario = Usuario(uid: 'u1', correo: 'a@b.co', rol: Rol.cliente);

  NuevoPedido nuevo() {
    final hoy = DateTime.now();
    return NuevoPedido(
      lineas: const [
        LineaPedido(nombre: 'Café', precio: 3500, minutosPreparacion: 3),
      ],
      franja: DateTime(hoy.year, hoy.month, hoy.day + 1, 12),
    );
  }

  test('crea el pedido y guarda su ticket local', () async {
    final pedidos = PedidosEnMemoria();
    final tickets = TicketsEnMemoria();
    final confirmar = ConfirmarPedido(pedidos, tickets);

    final pedido = await confirmar(usuario, nuevo());

    expect(pedido.claimId, startsWith('EB-'));
    expect(pedidos.creados, hasLength(1));
    expect(tickets.guardados[usuario.uid]?.id, pedido.id);
  });

  test('si falla la copia local, el pedido confirmado se conserva', () async {
    final pedidos = PedidosEnMemoria();
    final confirmar = ConfirmarPedido(pedidos, TicketsQueFallan());

    final pedido = await confirmar(usuario, nuevo());

    expect(pedido, isNotNull);
    expect(pedidos.creados, hasLength(1));
  });
}

import 'package:express_bites/domain/entities/linea_pedido.dart';
import 'package:express_bites/domain/entities/nuevo_pedido.dart';
import 'package:express_bites/domain/failures/falla.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final ahora = DateTime(2026, 11, 30, 9, 0);
  const cafe = LineaPedido(
    nombre: 'Café',
    precio: 3500,
    minutosPreparacion: 5,
  );
  const dosCafes = LineaPedido(
    nombre: 'Café',
    precio: 3500,
    minutosPreparacion: 5,
    cantidad: 2,
  );

  Matcher falla(String codigo) => throwsA(
    isA<Falla>().having((falla) => falla.codigo, 'codigo', codigo),
  );

  test('acepta una franja válida y calcula los subtotales', () {
    final pedido = NuevoPedido(
      lineas: const [cafe, dosCafes],
      franja: DateTime(2026, 11, 30, 10, 0),
      ahora: ahora,
    );
    expect(pedido.total, 10500);
  });

  test('RN-03: rechaza un carrito vacío', () {
    expect(
      () => NuevoPedido(
        lineas: const [],
        franja: DateTime(2026, 11, 30, 10, 0),
        ahora: ahora,
      ),
      falla('carrito-vacio'),
    );
  });

  test('RN-04: exige como mínimo 15 minutos antes de la recogida', () {
    expect(
      () => NuevoPedido(
        lineas: const [cafe],
        franja: DateTime(2026, 11, 30, 9, 14, 59),
        ahora: ahora,
      ),
      falla('franja-invalida'),
    );

    expect(
      () => NuevoPedido(
        lineas: const [cafe],
        franja: DateTime(2026, 11, 30, 9, 15),
        ahora: ahora,
      ),
      returnsNormally,
    );
  });

  test('no agrega una regla de horario comercial que no existe en V1', () {
    expect(
      () => NuevoPedido(
        lineas: const [cafe],
        franja: DateTime(2026, 11, 30, 22, 0),
        ahora: ahora,
      ),
      returnsNormally,
    );
  });
}

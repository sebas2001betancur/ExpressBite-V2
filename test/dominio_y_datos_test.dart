import 'package:express_bites/data/dtos/producto_dto.dart';
import 'package:express_bites/domain/entities/nuevo_producto.dart';
import 'package:express_bites/domain/failures/falla.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NuevoProducto', () {
    test('normaliza el nombre y la categoría', () {
      final nuevo = NuevoProducto(
        nombre: '  Café filtrado ',
        categoria: ' Bebidas calientes  ',
        precio: 4200,
        minutosPreparacion: 4,
      );

      expect(nuevo.nombre, 'Café filtrado');
      expect(nuevo.categoria, 'Bebidas calientes');
    });

    test('rechaza nombre/categoría vacíos, precio no positivo y tiempo negativo', () {
      final casosInvalidos = [
        {'nombre': '', 'categoria': 'Bebidas', 'precio': 100.0, 'minutos': 1},
        {'nombre': 'Café', 'categoria': ' ', 'precio': 100.0, 'minutos': 1},
        {'nombre': 'Café', 'categoria': 'Bebidas', 'precio': 0.0, 'minutos': 1},
        {'nombre': 'Café', 'categoria': 'Bebidas', 'precio': -5.0, 'minutos': 1},
        {'nombre': 'Café', 'categoria': 'Bebidas', 'precio': 100.0, 'minutos': -1},
      ];

      for (final caso in casosInvalidos) {
        expect(
          () => NuevoProducto(
            nombre: caso['nombre']! as String,
            categoria: caso['categoria']! as String,
            precio: caso['precio']! as double,
            minutosPreparacion: caso['minutos']! as int,
          ),
          throwsA(
            isA<Falla>().having(
              (falla) => falla.codigo,
              'codigo',
              'datos-invalidos',
            ),
          ),
        );
      }
    });
  });

  group('ProductoDto.desdeFila', () {
    test('convierte id entero, disponibilidad y precio a la entidad', () {
      final disponible = ProductoDto.desdeFila({
        'id': 7,
        'nombre': 'Café Americano',
        'categoria': 'Bebidas calientes',
        'precio': 3500,
        'minutos_preparacion': 3,
        'disponible': 1,
      }).aEntidad();

      final agotado = ProductoDto.desdeFila({
        'id': 8,
        'nombre': 'Croissant',
        'categoria': 'Repostería',
        'precio': 3000.0,
        'minutos_preparacion': 2,
        'disponible': 0,
      }).aEntidad();

      expect(disponible.id, '7');
      expect(disponible.disponible, isTrue);
      expect(disponible.precio, 3500);
      expect(agotado.id, '8');
      expect(agotado.disponible, isFalse);
    });
  });
}

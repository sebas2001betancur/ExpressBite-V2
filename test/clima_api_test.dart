import 'package:express_bites/data/api/clima_api_repository.dart';
import 'package:express_bites/domain/failures/falla.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  ClimaApiRepository crear(MockClientHandler manejador) {
    return ClimaApiRepository(cliente: MockClient(manejador));
  }

  Matcher falla(String codigo) => throwsA(
    isA<Falla>().having((falla) => falla.codigo, 'codigo', codigo),
  );

  test('convierte temperatura y precipitación para recomendar categoría', () async {
    final repo = crear(
      (_) async => http.Response(
        '{"current":{"temperature_2m":18.4,"precipitation":0.2}}',
        200,
      ),
    );
    final clima = await repo.actual();
    expect(clima.temperatura, 18.4);
    expect(clima.lluvia, 0.2);
    expect(clima.categoriaSugerida, 'Bebidas calientes');
  });

  test('una falla de red se comunica sin reintentos extra', () async {
    var llamadas = 0;
    final repo = crear((_) async {
      llamadas++;
      throw http.ClientException('sin red');
    });
    await expectLater(repo.actual(), falla('sin-conexion'));
    expect(llamadas, 1);
  });

  test('un estado distinto de 200 conserva el código del servidor', () async {
    final repo = crear((_) async => http.Response('error', 500));
    await expectLater(repo.actual(), falla('servidor-500'));
  });

  test('un JSON inesperado se traduce a respuesta-invalida', () async {
    final repo = crear((_) async => http.Response('{"otro":1}', 200));
    await expectLater(repo.actual(), falla('respuesta-invalida'));
  });
}

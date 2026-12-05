import 'package:express_bites/domain/entities/clima.dart';

class ClimaDto {
  const ClimaDto({required this.temperatura, required this.lluvia});

  factory ClimaDto.desdeJson(Object? json) {
    if (json is Map && json['current'] is Map) {
      final actual = json['current'] as Map;
      final temperatura = actual['temperature_2m'];
      final lluvia = actual['precipitation'];
      if (temperatura is num &&
          temperatura.isFinite &&
          lluvia is num &&
          lluvia.isFinite) {
        return ClimaDto(
          temperatura: temperatura.toDouble(),
          lluvia: lluvia.toDouble(),
        );
      }
    }
    throw const FormatException('Respuesta del clima inesperada.');
  }

  final double temperatura;
  final double lluvia;

  Clima aEntidad() => Clima(temperatura: temperatura, lluvia: lluvia);
}

/// Error esperado y neutral frente a la tecnología de persistencia.
///
/// La capa de datos traduce excepciones de Firebase/SQLite a [Falla]. La capa
/// de presentación traduce su código a un mensaje legible para la persona.
/**class Falla implements Exception {
  const Falla(this.codigo);

  final String codigo;

  @override
  String toString() => 'Falla($codigo)';
}
**/

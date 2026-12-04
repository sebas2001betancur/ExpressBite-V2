/// Estados internos de V2 con las mismas etiquetas que ve el usuario de V1.
/**enum EstadoPedido {
  pendiente,
  listo,
  entregado;

  static EstadoPedido desdeTexto(String? valor) {
    return switch (valor) {
      'en_preparacion' => EstadoPedido.pendiente,
      'listo' => EstadoPedido.listo,
      'entregado' => EstadoPedido.entregado,
      _ => EstadoPedido.pendiente,
    };
  }

  String get etiqueta => switch (this) {
    EstadoPedido.pendiente => 'En preparación',
    EstadoPedido.listo => 'Listo para recoger',
    EstadoPedido.entregado => 'Entregado',
  };
}**/

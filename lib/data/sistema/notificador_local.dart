import 'package:express_bites/domain/repositories/notificador.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Notificaciones locales de Android con `flutter_local_notifications` 19.x.
/**class NotificadorLocal implements Notificador {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _listo = false;
  int _contador = 0;

  Future<void> iniciar() async {
    try {
      await _plugin.initialize(
        const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        ),
      );
      await _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.requestNotificationsPermission();
      _listo = true;
    } on Exception {
      _listo = false;
    }
  }

  @override
  Future<void> avisar(String titulo, String cuerpo) async {
    if (!_listo) return;
    try {
      await _plugin.show(
        _contador++,
        titulo,
        cuerpo,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'pedidos',
            'Pedidos',
            channelDescription: 'Avisos del estado de tus pedidos',
            importance: Importance.high,
            priority: Priority.high,
          ),
        ),
      );
    } on Exception {
      // Una notificación fallida nunca debe romper un pedido.
    }
  }
}
**/

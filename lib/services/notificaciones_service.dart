
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../models/tarea.dart';

class NotificacionesService {
  static final FlutterLocalNotificationsPlugin plugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> inicializar() async {
    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('America/Lima'));

    const configuracionAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const configuracion = InitializationSettings(
      android: configuracionAndroid,
    );

    await plugin.initialize(configuracion);

    await plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  static Future<void> programar(Tarea tarea) async {
    if (tarea.completada) return;

    final fechaAviso = tz.TZDateTime(
      tz.local,
      tarea.fecha.year,
      tarea.fecha.month,
      tarea.fecha.day,
      9,
    );

    if (fechaAviso.isBefore(tz.TZDateTime.now(tz.local))) return;

    await plugin.zonedSchedule(
      tarea.id.hashCode & 0x7fffffff,
      'Recordatorio de tarea',
      'No olvides: ${tarea.titulo}',
      fechaAviso,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'recordatorios_tareas',
          'Recordatorios de tareas',
          channelDescription: 'Avisos de tareas pendientes',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  static Future<void> cancelar(String id) async {
    await plugin.cancel(id.hashCode & 0x7fffffff);
  }
}

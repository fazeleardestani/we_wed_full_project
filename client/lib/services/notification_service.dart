import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shamsi_date/shamsi_date.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static void initialize() {
    tz.initializeTimeZones();
    final AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    final InitializationSettings initializationSettings =
        InitializationSettings(android: initializationSettingsAndroid);
    _notificationsPlugin.initialize(initializationSettings);
  }

  static Future<void> scheduleNotification(
      String persianDate, String task) async {
    List<String> dateParts = persianDate.split('-');
    Jalali jalaliDate = Jalali(int.parse(dateParts[0]), int.parse(dateParts[1]),
        int.parse(dateParts[2]));
    DateTime convertedDate = jalaliDate.toDateTime();

    var androidDetails = AndroidNotificationDetails(
        'channel_id', 'channel_name',
        importance: Importance.max, priority: Priority.high);
    var platformDetails = NotificationDetails(android: androidDetails);

    _notificationsPlugin.zonedSchedule(
        0,
        'یادآوری تسک',
        task,
        tz.TZDateTime.from(DateTime.now().add(Duration(seconds: 10)), tz.local),
        platformDetails,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: DateTimeComponents.time);
  }
}

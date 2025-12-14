import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:we_wed/firebase_options.dart';
import 'package:we_wed/themes/app_themes.dart';
import 'package:we_wed/utils/my_strings.dart';
import 'package:we_wed/routes/names.dart';
import 'package:we_wed/routes/pages.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:workmanager/workmanager.dart';

const dailyNotificationTask = "dailyNotificationTask";

void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
        FlutterLocalNotificationsPlugin();
    var androidSettings = const AndroidInitializationSettings('app_icon');
    var initializationSettings =
        InitializationSettings(android: androidSettings);
    await flutterLocalNotificationsPlugin.initialize(initializationSettings);

    var androidPlatformChannelSpecifics = const AndroidNotificationDetails(
        'daily_notification_channel', 'Daily Notifications',
        channelDescription: 'This channel is used for daily notifications.',
        importance: Importance.max,
        priority: Priority.high,
        showWhen: false);
    var platformChannelSpecifics =
        NotificationDetails(android: androidPlatformChannelSpecifics);

    await flutterLocalNotificationsPlugin.show(
        0, 'صبح بخیر!', 'از کارات جا نمونی', platformChannelSpecifics);

    return Future.value(true);
  });
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final now = DateTime.now();
  final todayAtEightAM = DateTime(now.year, now.month, now.day, 8);
  final tomorrowAtEightAM = todayAtEightAM.add(const Duration(days: 1));
  final initialDelay = now.isBefore(todayAtEightAM) 
                        ? todayAtEightAM.difference(now) 
                        : tomorrowAtEightAM.difference(now);

  Workmanager().initialize(callbackDispatcher, isInDebugMode: true);
  Workmanager().registerPeriodicTask(
    "1",
    dailyNotificationTask,
    frequency: const Duration(days: 1),
    initialDelay: initialDelay,
  );

  runApp(const MainApp());
}


class MainApp extends StatelessWidget {
  const MainApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: AppThemes.lightTheme,
      title: MyStrings.weWed,
      locale: const Locale('fa'),
      textDirection: TextDirection.rtl,
      debugShowCheckedModeBanner: false,
      getPages: Pages.pages,
      initialRoute: NamedRoute.initialRoute,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

final FlutterLocalNotificationsPlugin notifications =
FlutterLocalNotificationsPlugin();

Future<void> scheduleDailyReminder() async {
  tz.initializeTimeZones();
  final time = tz.TZDateTime.from(
    DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day, 20),
    tz.local,
  );

  await notifications.zonedSchedule(
    0,
    "Habit Wallet",
    "You haven't added any transactions today!",
    time,
    const NotificationDetails(
      android: AndroidNotificationDetails(
        "daily_reminder",
        "Daily Reminder",
      ),
    ),
    uiLocalNotificationDateInterpretation:
    UILocalNotificationDateInterpretation.absoluteTime,
    matchDateTimeComponents: DateTimeComponents.time,
  );
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
  const initSettings = InitializationSettings(android: androidInit);
  await notifications.initialize(initSettings);

  await scheduleDailyReminder(); // schedule reminder on app start

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Habit Wallet Lite")),
        body: const Center(child: Text("Hello Habit Wallet")),
      ),
    );
  }
}

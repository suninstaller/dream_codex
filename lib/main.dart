import 'package:flutter/material.dart';
import 'package:dream_codex/services/storage_service.dart';
import 'package:dream_codex/services/alarm_service.dart';
import 'package:dream_codex/screens/home_screen.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init();
  await AlarmService.init(navigatorKey);
  await AlarmService.setReentryAlarm(StorageService.getReentryTime());
  await AlarmService.setWakeAlarm(StorageService.getWakeTime());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dream Codex',
      theme: ThemeData(primarySwatch: Colors.blue),
      navigatorKey: navigatorKey,
      home: HomeScreen(),
    );
  }
}

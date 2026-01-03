import 'package:alarm/alarm.dart';
import 'package:flutter/material.dart';
import 'package:dream_codex/screens/reentry_screen.dart';
import 'package:dream_codex/screens/wake_screen.dart';

class AlarmService {
  static Future<void> init(GlobalKey<NavigatorState> navigatorKey) async {
    await Alarm.init();
    Alarm.ringStream.stream.listen((alarmId) {
      final state = navigatorKey.currentState;
      if (state == null) return;
      if (alarmId == 1) {
        state.push(MaterialPageRoute(builder: (_) => ReentryScreen()));
      } else if (alarmId == 2) {
        state.push(MaterialPageRoute(builder: (_) => WakeScreen()));
      }
    });
  }

  static Future<void> setReentryAlarm(TimeOfDay time) async {
    final now = DateTime.now();
    var alarmDateTime = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    if (alarmDateTime.isBefore(now)) {
      alarmDateTime = alarmDateTime.add(const Duration(days: 1));
    }

    final settings = AlarmSettings(
      id: 1,
      dateTime: alarmDateTime,
      assetAudioPath: 'assets/audio/delta_432.mp3',
      loopAudio: true,
      vibrate: false,
      volume: 0.5,
      notificationTitle: 'Dream Re-entry',
      notificationBody: 'Time to record your dream.',
      enableNotificationOnKill: true,
    );
    await Alarm.set(alarmSettings: settings);
  }

  static Future<void> setWakeAlarm(TimeOfDay time) async {
    final now = DateTime.now();
    var alarmDateTime = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    if (alarmDateTime.isBefore(now)) {
      alarmDateTime = alarmDateTime.add(const Duration(days: 1));
    }

    final settings = AlarmSettings(
      id: 2,
      dateTime: alarmDateTime,
      assetAudioPath: 'assets/audio/theta_528.mp3',
      loopAudio: false,
      vibrate: true,
      volume: 0.8,
      notificationTitle: 'Wake Up',
      notificationBody: 'What do you remember?',
      enableNotificationOnKill: true,
    );
    await Alarm.set(alarmSettings: settings);
  }

  static Future<void> stopAlarm(int id) async {
    await Alarm.stop(id);
  }
}

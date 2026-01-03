import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:dream_codex/models/entry.dart';

class StorageService {
  static late Box<Entry> dreamBox;
  static late Box settingsBox;
  static late Directory vaultDir;

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(EntryAdapter());
    dreamBox = await Hive.openBox<Entry>('dreams');
    settingsBox = await Hive.openBox('settings');

    final appDir = await getApplicationDocumentsDirectory();
    vaultDir = Directory('${appDir.path}/vault');
    if (!await vaultDir.exists()) await vaultDir.create(recursive: true);
  }

  static String getRecordingPath(DateTime date, bool isThreeAm) {
    final formattedDate = '${date.year}${date.month.toString().padLeft(2, '0')}${date.day.toString().padLeft(2, '0')}';
    return '${vaultDir.path}/${formattedDate}_${isThreeAm ? '03AM' : 'WAKE'}.m4a';
  }

  static Future<Entry> getOrCreateEntry(DateTime date, String glyph) async {
    final key = date.toIso8601String().split('T')[0];
    var entry = dreamBox.get(key);
    if (entry == null) {
      entry = Entry(date: date, glyph: glyph);
      await dreamBox.put(key, entry);
    }
    return entry;
  }

  static List<Entry> getAllEntries() {
    return dreamBox.values.toList()..sort((a, b) => b.date.compareTo(a.date));
  }

  static String getSelectedGlyph() {
    return settingsBox.get('glyph', defaultValue: 'glyph_1') as String;
  }

  static void setSelectedGlyph(String glyph) {
    settingsBox.put('glyph', glyph);
  }

  static TimeOfDay getReentryTime() {
    final saved = settingsBox.get('reentry_time', defaultValue: '03:00') as String;
    final parts = saved.split(':');
    return TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
  }

  static void setReentryTime(TimeOfDay time) {
    settingsBox.put('reentry_time', '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}');
  }

  static TimeOfDay getWakeTime() {
    final saved = settingsBox.get('wake_time', defaultValue: '08:00') as String;
    final parts = saved.split(':');
    return TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
  }

  static void setWakeTime(TimeOfDay time) {
    settingsBox.put('wake_time', '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}');
  }
}

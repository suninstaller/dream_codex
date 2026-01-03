import 'package:flutter/material.dart';
import 'package:dream_codex/services/storage_service.dart';
import 'package:dream_codex/services/alarm_service.dart';
import 'package:dream_codex/services/audio_service.dart';
import 'package:dream_codex/screens/vault_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, String>> glyphs = List.generate(16, (i) => {
        'id': 'glyph_${i + 1}',
        'label': 'Glyph ${i + 1}',
        'path': 'assets/images/glyph_${i + 1}.png',
      });

  late String selectedGlyph;
  late TimeOfDay reentryTime;
  late TimeOfDay wakeTime;
  final AudioService audioService = AudioService();

  @override
  void initState() {
    super.initState();
    selectedGlyph = StorageService.getSelectedGlyph();
    reentryTime = StorageService.getReentryTime();
    wakeTime = StorageService.getWakeTime();
  }

  @override
  Widget build(BuildContext context) {
    final selected = glyphs.firstWhere((g) => g['id'] == selectedGlyph);

    return Scaffold(
      appBar: AppBar(title: const Text('Dream Codex')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text('Next Re-entry Alarm: ${reentryTime.format(context)}'),
            ElevatedButton(
              onPressed: () async {
                final time = await showTimePicker(context: context, initialTime: reentryTime);
                if (time != null) {
                  setState(() => reentryTime = time);
                  StorageService.setReentryTime(time);
                  await AlarmService.setReentryAlarm(time);
                }
              },
              child: const Text('Set Re-entry Time'),
            ),
            Text('Next Wake Alarm: ${wakeTime.format(context)}'),
            ElevatedButton(
              onPressed: () async {
                final time = await showTimePicker(context: context, initialTime: wakeTime);
                if (time != null) {
                  setState(() => wakeTime = time);
                  StorageService.setWakeTime(time);
                  await AlarmService.setWakeAlarm(time);
                }
              },
              child: const Text('Set Wake Time'),
            ),
            const SizedBox(height: 20),
            Text('Selected Glyph: ${selected['label']}'),
            Image.asset(selected['path'] ?? ''),
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Select Glyph'),
                    content: SingleChildScrollView(
                      child: Column(
                        children: glyphs
                            .map((g) => ListTile(
                                  leading: Image.asset(g['path']!),
                                  title: Text(g['label']!),
                                  onTap: () {
                                    setState(() => selectedGlyph = g['id']!);
                                    StorageService.setSelectedGlyph(g['id']!);
                                    Navigator.pop(ctx);
                                  },
                                ))
                            .toList(),
                      ),
                    ),
                  ),
                );
              },
              child: const Text('Change Glyph'),
            ),
            ElevatedButton(
              onPressed: () {
                final random = glyphs[DateTime.now().millisecondsSinceEpoch % glyphs.length];
                setState(() => selectedGlyph = random['id']!);
                StorageService.setSelectedGlyph(random['id']!);
              },
              child: const Text('Pull Random Glyph'),
            ),
            ElevatedButton(
              onPressed: () => audioService.playLoopingTone('assets/audio/delta_432.mp3'),
              child: const Text('Preview Tone'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => VaultScreen())),
              child: const Text('Vault'),
            ),
          ],
        ),
      ),
    );
  }
}

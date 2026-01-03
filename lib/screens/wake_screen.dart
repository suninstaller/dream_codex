import 'package:flutter/material.dart';
import 'package:dream_codex/models/entry.dart';
import 'package:dream_codex/services/recorder_service.dart';
import 'package:dream_codex/services/storage_service.dart';
import 'package:dream_codex/services/audio_service.dart';
import 'package:dream_codex/services/alarm_service.dart';

class WakeScreen extends StatefulWidget {
  @override
  _WakeScreenState createState() => _WakeScreenState();
}

class _WakeScreenState extends State<WakeScreen> {
  final RecorderService recorder = RecorderService();
  final AudioService audioService = AudioService();
  bool isRecording = false;
  String? recordingPath;
  final today = DateTime.now();
  late Entry entry;
  String glyph = StorageService.getSelectedGlyph();

  @override
  void initState() {
    super.initState();
    recorder.init();
    _loadEntry();
  }

  Future<void> _loadEntry() async {
    entry = await StorageService.getOrCreateEntry(today, glyph);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('What do you remember now?'),
            Image.asset('assets/images/$glyph.png'),
            ElevatedButton(
              onPressed: () async {
                if (isRecording) {
                  await recorder.stopRecording();
                  entry.wakePath = recordingPath;
                  await entry.save();
                  setState(() => isRecording = false);
                } else {
                  recordingPath = StorageService.getRecordingPath(today, false);
                  await recorder.startRecording(recordingPath!);
                  setState(() => isRecording = true);
                }
              },
              child: Text(isRecording ? 'Stop Recording' : 'Record Wake Echo'),
            ),
            if (entry.threeAmPath != null)
              ElevatedButton(
                onPressed: () => audioService.playRecording(entry.threeAmPath!),
                child: const Text('Play 3AM Log'),
              ),
            ElevatedButton(
              onPressed: () async {
                await AlarmService.stopAlarm(2);
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    recorder.dispose();
    audioService.stop();
    super.dispose();
  }
}

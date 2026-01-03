import 'package:flutter/material.dart';
import 'package:dream_codex/models/entry.dart';
import 'package:dream_codex/services/recorder_service.dart';
import 'package:dream_codex/services/storage_service.dart';
import 'package:dream_codex/services/audio_service.dart';
import 'package:dream_codex/services/alarm_service.dart';

class ReentryScreen extends StatefulWidget {
  @override
  _ReentryScreenState createState() => _ReentryScreenState();
}

class _ReentryScreenState extends State<ReentryScreen> {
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
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedOpacity(
              opacity: 1.0,
              duration: const Duration(seconds: 1),
              child: Image.asset('assets/images/$glyph.png'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (isRecording) {
                  await recorder.stopRecording();
                  entry.threeAmPath = recordingPath;
                  await entry.save();
                  setState(() => isRecording = false);
                } else {
                  recordingPath = StorageService.getRecordingPath(today, true);
                  await recorder.startRecording(recordingPath!);
                  setState(() => isRecording = true);
                }
              },
              child: Text(isRecording ? 'Stop Recording' : 'Record Now'),
            ),
            ElevatedButton(
              onPressed: () async {
                await AlarmService.stopAlarm(1);
                await audioService.playLoopingTone('assets/audio/delta_432.mp3');
              },
              child: const Text('Return to Sleep'),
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

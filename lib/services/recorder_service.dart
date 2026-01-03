import 'package:flutter_sound/flutter_sound.dart';
import 'package:permission_handler/permission_handler.dart';

class RecorderService {
  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();

  Future<void> init() async {
    final status = await Permission.microphone.request();
    if (status != PermissionStatus.granted) {
      throw 'Microphone permission denied';
    }
    await _recorder.openRecorder();
  }

  Future<String> startRecording(String path) async {
    await _recorder.startRecorder(
      toFile: path,
      codec: Codec.aacMP4,
      bitRate: 128000,
      sampleRate: 44100,
    );
    return path;
  }

  Future<void> stopRecording() async {
    await _recorder.stopRecorder();
  }

  void dispose() {
    _recorder.closeRecorder();
  }
}

import 'package:just_audio/just_audio.dart';

class AudioService {
  final AudioPlayer _player = AudioPlayer();

  Future<void> playLoopingTone(String tonePath) async {
    await _player.setAsset(tonePath);
    _player.setLoopMode(LoopMode.one);
    await _player.play();
  }

  Future<void> stop() async {
    await _player.stop();
  }

  Future<void> playRecording(String path) async {
    await _player.setFilePath(path);
    await _player.play();
  }
}

import 'package:just_audio/just_audio.dart';

class AudioService {
  static final AudioPlayer player = AudioPlayer();

  static Future<void> playSong(String path) async {
    await player.setAudioSource(AudioSource.uri(Uri.file(path)));
    player.play();
  }

  static Future<void> playPause() async {
    if (player.playing) {
      await player.pause();
    } else {
      await player.play();
    }
  }

  static Future<void> stop() async {
    await player.stop();
  }

  static Future<void> seek(Duration position) async {
    await player.seek(position);
  }
}

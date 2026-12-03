import 'package:audioplayers/audioplayers.dart';

class SoundService {
  static final AudioPlayer _bgmPlayer = AudioPlayer();
  static bool _isMuted = false;
  static bool get isMuted => _isMuted;

  static Future<void> startBgmAfterUserGesture() async {
    if (_isMuted) return;
    if (_bgmPlayer.state == PlayerState.playing) return;
    await _bgmPlayer.setSource(AssetSource('mus/background.mp3'));
    await _bgmPlayer.setReleaseMode(ReleaseMode.loop);
    await _bgmPlayer.resume();
  }

  static void _playSound(String path, {double volume = 1.0}) {
    if (_isMuted) return;
    AudioPlayer().play(AssetSource(path), volume: volume);
  }

  static void playWin() => _playSound('mus/win.mp3');
  static void playJackpot() => _playSound('mus/jackpot.mp3');
  static void playLose() => _playSound('mus/lose.mp3', volume: 0.7);
  static void playClick() => _playSound('mus/click.mp3', volume: 0.6);

  static Future<void> toggleMute() async {
    _isMuted = !_isMuted;
    if (_isMuted) {
      await _bgmPlayer.pause();
    } else {
      await _bgmPlayer.resume();
    }
  }
}
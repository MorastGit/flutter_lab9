import 'package:audioplayers/audioplayers.dart';

class SoundService {
  static AudioPlayer? _backgroundPlayer;
  static bool _backgroundStarted = false;
  static bool _isMuted = false;

  static final List<AudioPlayer> _sfxPool = [];
  static int _sfxIndex = 0;
  static const int _poolSize = 4;

  static bool get isMuted => _isMuted;

  static Future<void> init() async {
    for (int i = 0; i < _poolSize; i++) {
      final p = AudioPlayer();
      await p.setPlayerMode(PlayerMode.lowLatency);
      _sfxPool.add(p);
    }
  }

  static Future<void> startBgmAfterUserGesture() async {
    if (_backgroundStarted || _isMuted) return;
    _backgroundStarted = true;

    _backgroundPlayer = AudioPlayer();
    await _backgroundPlayer!.setReleaseMode(ReleaseMode.loop);
    await _backgroundPlayer!.setVolume(0.4);
    await _backgroundPlayer!.play(AssetSource('mus/background.mp3'));
  }

  static Future<void> _playSound(String fileName, {double volume = 1.0}) async {
    if (_isMuted) return;

    final player = _sfxPool[_sfxIndex % _poolSize];
    _sfxIndex++;

    await player.stop();
    await player.setVolume(volume);
    await player.play(AssetSource('mus/$fileName'));
  }

  static void playWin() => _playSound('win.mp3');
  static void playJackpot() => _playSound('jackpot.mp3');
  static void playLose() => _playSound('lose.mp3', volume: 0.7);
  static void playClick() => _playSound('click.mp3', volume: 0.6);

  static Future<void> toggleMute() async {
    _isMuted = !_isMuted;
    if (_isMuted) {
      await _backgroundPlayer?.pause();
    } else {
      await _backgroundPlayer?.resume();
    }
  }
}
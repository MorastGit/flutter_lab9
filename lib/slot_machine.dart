import 'dart:math';
import 'package:flutter/material.dart';
import 'slot_row.dart';
import 'sound_service.dart';

class SlotMachine extends StatefulWidget {
  const SlotMachine({super.key});

  @override
  State<SlotMachine> createState() => _SlotMachineState();
}

class _SlotMachineState extends State<SlotMachine> {
  static const _cherry = 'assets/material/cherry.png';
  static const _lemon = 'assets/material/lemon.png';
  static const _seven = 'assets/material/seven.png';
  static const _symbols = [_cherry, _lemon, _seven];

  var _message = '';
  var _isSpinning = false;
  var _isJackpot = false;


  var _isMuted = SoundService.isMuted;

  final _random = Random();

  var _coins = 10;
  var _slot1 = _cherry;
  var _slot2 = _lemon;
  var _slot3 = _seven;

  @override
  void initState() {
    super.initState();
    SoundService.init();
  }

  Future<String> _spinReel({
    required int totalTicks,
    required void Function(String) onTick,
  }) async {
    String result = _symbols[0];
    for (int i = 0; i < totalTicks; i++) {
      final progress = i / totalTicks;
      final delay = progress < 0.5
          ? 40
          : progress < 0.8
              ? 100
              : 200;

      await Future.delayed(Duration(milliseconds: delay));
      if (!mounted) return result;

      result = _symbols[_random.nextInt(_symbols.length)];
      onTick(result);
    }
    return result;
  }

  Future<void> _spin() async {
    if (!mounted || _coins <= 0 || _isSpinning) return;

      await SoundService.startBgmAfterUserGesture();
      SoundService.playClick();

    setState(() {
      _isSpinning = true;
      _isJackpot = false;
      _message = '';
    });

    final results = await Future.wait([
      _spinReel(
        totalTicks: 10,
        onTick: (val) => setState(() => _slot1 = val),
      ),
      _spinReel(
        totalTicks: 13,
        onTick: (val) => setState(() => _slot2 = val),
      ),
      _spinReel(
        totalTicks: 16,
        onTick: (val) => setState(() => _slot3 = val),
      ),
    ]);

    if (!mounted) return;

    final isWin = results[0] == results[1] && results[1] == results[2];
    final isJackpot = isWin && results[0] == _seven;

    await Future.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;

  
    if (isJackpot) {
      SoundService.playJackpot();
    } else if (isWin) {
      SoundService.playWin();
    } else {
      SoundService.playLose();
    }

    setState(() {
      _isSpinning = false;
      _isJackpot = isJackpot;
      if (isJackpot) {
        _coins += 10;
        _message = 'ДЖЕКПОТ! 🎰🎰🎰 +10 монет';
      } else if (isWin) {
        _coins += 3;
        _message = 'Победа! 🎉 +3 монеты';
      } else {
        _coins -= 1;
        _message = _coins == 0
            ? 'Монеты закончились! 😢 БИДАА'
            : 'КРУТИ ЕЩЕ РАЗ  -1 монета';
      }
    });
  }

  void _reset() {
    if (_isSpinning) return;
    setState(() {
      _coins = 10;
      _slot1 = _cherry;
      _slot2 = _lemon;
      _slot3 = _seven;
      _message = '';
      _isJackpot = false;
    });
  }

  void _toggleMute() {
    SoundService.toggleMute();
    setState(() {
      _isMuted = SoundService.isMuted;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          onPressed: _toggleMute,
          icon: Icon(
            _isMuted ? Icons.volume_off : Icons.volume_up,
          ),
          color: Colors.white,
          iconSize: 32,
          tooltip: _isMuted ? 'Включить звук' : 'Выключить звук',
        ),
        Text(
          '💰 Монеты: $_coins',
          style: const TextStyle(
            fontSize: 28,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 40),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(_slot1, width: 100, height: 100),
              const SizedBox(width: 16),
              Image.asset(_slot2, width: 100, height: 100),
              const SizedBox(width: 16),
              Image.asset(_slot3, width: 100, height: 100),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(
          _message,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: _isJackpot ? 24 : 20,
            fontWeight: _isJackpot ? FontWeight.bold : FontWeight.normal,
            color: _isJackpot ? Colors.amber : Colors.white,
          ),
        ),
        const SizedBox(height: 40),
        ElevatedButton(
          onPressed: (_coins > 0 && !_isSpinning) ? _spin : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.amber,
            padding: const EdgeInsets.symmetric(
              horizontal: 48,
              vertical: 16,
            ),
          ),
          child: const Text(
            'КРУТИТЬ 🎰',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 12),
        TextButton(
          onPressed: _isSpinning ? null : _reset,
          child: const Text(
            'Начать заново',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }
}
import 'dart:math';
import 'package:flutter/material.dart';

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

  final _random = Random();

  var _coins = 10;
  var _slot1 = _cherry;
  var _slot2 = _lemon;
  var _slot3 = _seven;
  var _message = '';

  void _spin() {
    if (_coins <= 0) {
      setState(() {
        _message = 'Монеты закончились! 😢';
      });
      return;
    }

    setState(() {
      _slot1 = _symbols[_random.nextInt(_symbols.length)];
      _slot2 = _symbols[_random.nextInt(_symbols.length)];
      _slot3 = _symbols[_random.nextInt(_symbols.length)];
      if (_slot1 == _slot2 && _slot2 == _slot3) {
        _coins += 3;
        _message = 'Победа! 🎉 +3 монеты';
      } else {
        _coins -= 1;
        _message = _coins == 0
            ? 'Монеты закончились! 😢 БИДАА'
            : 'Попробуй ещё раз 😔 -1 монета';
      }
    });
  }

  void _reset() {
    setState(() {
      _coins = 10;
      _slot1 = _cherry;
      _slot2 = _lemon;
      _slot3 = _seven;
      _message = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '💰 Монеты: $_coins',
          style: const TextStyle(
            fontSize: 28,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ), // TextStyle
        ), // Text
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
          ), // Row
        ), // FittedBox
        const SizedBox(height: 24),
        Text(
          _message,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 20,
            color: Colors.white,
          ), // TextStyle
        ), // Text
        const SizedBox(height: 40),
        ElevatedButton(
          onPressed: _coins > 0 ? _spin : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.amber,
            padding: const EdgeInsets.symmetric(
              horizontal: 48,
              vertical: 16,
            ), // EdgeInsets.symmetric
          ),
          child: Text(
            'КРУТИТЬ 🎰',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ), // TextStyle
          ), // Text
        ), // ElevatedButton
        const SizedBox(height: 12),
        TextButton(
          onPressed: _reset,
          child: const Text(
            'Начать заново',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ), // TextStyle
          ), // Text
        ), // TextButton
      ],
    ); // Column
  }
}
import 'dart:math';

class Dice {
  final List<String?> _values = List.filled(5, '-');
  final List<bool> _held;

  Dice(int numDice)
      // : _values = List<String?>.filled(numDice, '-'),
      : _held = List<bool>.filled(numDice, false);

  List<String> get values => List<String>.unmodifiable(_values.nonNulls);

  String? operator [](int index) => _values[index];

  bool isHeld(int index) => _held[index];

  void clear() {
    for (var i = 0; i < _values.length; i++) {
      _values[i] = '-';
      _held[i] = false;
    }
  }

  void roll() {
    for (var i = 0; i < _values.length; i++) {
      if (!_held[i]) {
        _values[i] = (Random().nextInt(6) + 1).toString();
      }
    }
  }

  void toggleHold(int index) {
    _held[index] = !_held[index];
  }
}

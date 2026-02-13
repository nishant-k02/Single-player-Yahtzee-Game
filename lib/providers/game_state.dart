import 'package:flutter/material.dart';
import '../models/dice.dart';
import '../models/scorecard.dart';

class GameState extends ChangeNotifier {
  late Dice dice;
  int rollCount = 0;
  ScoreCard scoreCard = ScoreCard();

  GameState() {
    dice = Dice(5);
  }

  void rollDice() {
    if (rollCount < 3) {
      dice.roll();
      rollCount++;
      notifyListeners();
    }
  }

  void toggleHold(int index) {
    if (rollCount > 0) {
      dice.toggleHold(index);
      notifyListeners();
    }
  }

  void registerScore(ScoreCategory category) {
    if (scoreCard[category] != null) {
      return;
    }
    scoreCard.registerScore(category, dice.values);
    dice.clear();
    rollCount = 0;
    notifyListeners();
  }

  void restartGame() {
    scoreCard.clear();
    rollCount = 0;
    dice.clear();
    notifyListeners();
  }
}

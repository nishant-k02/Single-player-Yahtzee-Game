import 'package:flutter/material.dart';
import 'dice_display.dart';
import 'scorecard_display.dart';
import '../providers/game_state.dart';
import 'package:provider/provider.dart';

class Yahtzee extends StatelessWidget {
  const Yahtzee({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(
            child: Text('Yahtzee',
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white))),
        backgroundColor: Colors.purpleAccent,
      ),
      body: Consumer<GameState>(
        builder: (context, gameState, child) {
          // Check if the game is completed (all categories are scored)
          if (gameState.scoreCard.completed) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _showGameEndDialog(context, gameState);
            });
          }

          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.purple.shade100, Colors.pink.shade100],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // Dice display
                  const DiceDisplay(),
                  const SizedBox(height: 20),

                  // Roll Button
                  RollButton(gameState: gameState),

                  const SizedBox(height: 8),

                  // Roll count text
                  Text('Roll Count: ${gameState.rollCount}',
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 20),

                  // Scorecard display
                  const Expanded(child: ScoreCardDisplay()),

                  const SizedBox(height: 20),

                  // Total score display
                  TotalScoreDisplay(gameState: gameState),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // Function to show the game end dialog
  void _showGameEndDialog(BuildContext context, GameState gameState) {
    showDialog(
      context: context,
      barrierDismissible: false, // Prevent closing by tapping outside
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Game Over'),
          content: Text(
            'Your final score is: ${gameState.scoreCard.total}',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          actions: [
            TextButton(
              onPressed: () {
                gameState.restartGame(); // Restart the game
                Navigator.of(context).pop(); // Dismiss dialog
              },
              child: const Text('Restart Game'),
            ),
          ],
        );
      },
    );
  }
}

class RollButton extends StatelessWidget {
  final GameState gameState;

  const RollButton({super.key, required this.gameState});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: gameState.rollCount < 3 ? gameState.rollDice : null,
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(200, 60),
        textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        backgroundColor: Colors.blueAccent,
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Text(
        gameState.rollCount < 3 ? 'Roll Dice' : 'Max Rolls Reached',
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}

class TotalScoreDisplay extends StatelessWidget {
  final GameState gameState;

  const TotalScoreDisplay({super.key, required this.gameState});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Total Score: ${gameState.scoreCard.total}',
      style: const TextStyle(
          fontSize: 24, fontWeight: FontWeight.bold, color: Colors.purple),
    );
  }
}

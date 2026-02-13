import 'package:flutter/material.dart';
import '../providers/game_state.dart';
import 'package:provider/provider.dart';

class DiceDisplay extends StatelessWidget {
  const DiceDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    final gameState = Provider.of<GameState>(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        gameState.dice.values.length,
        (index) {
          return Flexible(
            flex: 1,
            child: GestureDetector(
              onTap: () => gameState.toggleHold(index),
              child: Container(
                margin: const EdgeInsets.all(8),
                width: MediaQuery.of(context).size.width /
                    (gameState.dice.values.length + 1),
                height: 60,
                decoration: BoxDecoration(
                  color: gameState.dice.isHeld(index)
                      ? Colors.blueAccent
                      : Colors.orangeAccent,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      offset: const Offset(4, 4),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    gameState.dice[index] ?? '-',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

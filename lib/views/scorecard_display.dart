import 'package:flutter/material.dart';
import '../models/scorecard.dart';
import '../providers/game_state.dart';
import 'package:provider/provider.dart';

class ScoreCardDisplay extends StatelessWidget {
  const ScoreCardDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    final gameState = Provider.of<GameState>(context);

    final leftCategories = ScoreCategory.values.take(6).toList();
    final middleCategories = ScoreCategory.values.skip(6).take(6).toList();
    final rightCategories = ScoreCategory.values.skip(12).toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        final bool shouldScroll = constraints.maxHeight < 720;

        final content = Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                      child: _buildCategoryColumn(leftCategories, gameState)),
                  const SizedBox(width: 20),
                  Expanded(
                      child: _buildCategoryColumn(middleCategories, gameState)),
                  const SizedBox(width: 20),
                  Expanded(
                      child: _buildCategoryColumn(rightCategories, gameState)),
                ],
              ),
            ],
          ),
        );

        if (shouldScroll) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: content,
            ),
          );
        } else {
          return content;
        }
      },
    );
  }

  Widget _buildCategoryColumn(
      List<ScoreCategory> categories, GameState gameState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: categories.map((category) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 5.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  category.name,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
              gameState.scoreCard[category] != null
                  ? Text(
                      gameState.scoreCard[category]!.toString(),
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                    )
                  : ElevatedButton(
                      onPressed: gameState.rollCount > 0
                          ? () {
                              gameState.registerScore(category);
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(90, 36),
                        backgroundColor: Colors.greenAccent,
                        textStyle: const TextStyle(fontSize: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                        elevation: 3,
                      ),
                      child: const Text('Pick'),
                    ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

import 'package:flutter/material.dart';

import '../models/fruit_models.dart';
import 'fruit_card.dart';

class FruitGrid extends StatelessWidget {
  final List<FruitOption> options;
  final bool inputLocked;
  final int flashIndex;
  final int flashNonce;
  final int shakeIndex;
  final int shakeNonce;
  final void Function(int index) onTapFruit;

  const FruitGrid({
    super.key,
    required this.options,
    required this.inputLocked,
    required this.flashIndex,
    required this.flashNonce,
    required this.shakeIndex,
    required this.shakeNonce,
    required this.onTapFruit,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final shortestSide = constraints.biggest.shortestSide.clamp(
          0.0,
          double.infinity,
        );
        final gridSize = shortestSide;

        return Center(
          child: SizedBox(
            width: gridSize,
            child: GridView.builder(
              padding: const EdgeInsets.all(10),
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.9,
              ),
              itemCount: options.length,
              itemBuilder: (context, index) {
                final fruit = options[index];
                final isFlash = index == flashIndex;
                final isShake = index == shakeIndex;

                return FruitCard(
                  fruit: fruit,
                  enabled: !inputLocked,
                  isCorrectFlash: isFlash,
                  correctFlashNonce: isFlash ? flashNonce : null,
                  isShaking: isShake,
                  shakeNonce: isShake ? shakeNonce : null,
                  onTap: () => onTapFruit(index),
                );
              },
            ),
          ),
        );
      },
    );
  }
}

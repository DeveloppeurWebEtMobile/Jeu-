import 'dart:ui';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

import '../models/fruit_models.dart';

class FruitCard extends StatelessWidget {
  final FruitOption fruit;
  final bool enabled;
  final bool isCorrectFlash;
  final int? correctFlashNonce;
  final bool isShaking;
  final int? shakeNonce;
  final VoidCallback onTap;

  const FruitCard({
    super.key,
    required this.fruit,
    required this.enabled,
    required this.isCorrectFlash,
    this.correctFlashNonce,
    required this.isShaking,
    this.shakeNonce,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor = isCorrectFlash
        ? Colors.greenAccent.withValues(alpha: 0.95)
        : Colors.white.withValues(alpha: 0.14);

    // final backgroundColor = isCorrectFlash
    //     ? Colors.greenAccent.withValues(alpha: 0.18)
    //     : Colors.white.withValues(alpha: 0.06);

    final card = ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: Material(
        color: Colors.white, // Fond blanc pur
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: enabled ? onTap : null,
          child: AnimatedContainer(
            key: isCorrectFlash
                ? ValueKey<int>(correctFlashNonce ?? 0)
                : const ValueKey<int>(0),
            duration: const Duration(milliseconds: 180),
            decoration: BoxDecoration(
              color: Colors.white, // Assure le fond blanc
              border: Border.all(
                color: borderColor,
              ), // Garde la bordure pour le feedback
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(
                    alpha: 0.08,
                  ), // Ombre plus légère pour fond blanc
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Stack(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment:
                      CrossAxisAlignment.stretch, // Pour bien centrer
                  children: [
                    Expanded(
                      // Utilise l'espace disponible pour l'image
                      child: Image.asset(
                        fruit.imageAssetPath,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.image_not_supported_outlined,
                            color: Colors.blue.withValues(alpha: 0.4),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      fruit.displayName,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: Colors.blue.shade700, // Texte en bleu
                        letterSpacing: 0.15,
                      ),
                    ),
                  ],
                ),
                if (isCorrectFlash)
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Icon(
                      Icons.check_circle_rounded,
                      color: Colors.green, // Vert pour le succès
                      size: 22,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );

    if (isShaking) {
      return ShakeX(
        key: ValueKey<int>(shakeNonce ?? 0),
        duration: const Duration(milliseconds: 620),
        child: card,
      );
    }

    return card;
  }
}

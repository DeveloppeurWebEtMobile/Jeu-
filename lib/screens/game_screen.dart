import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/game_controller.dart';
import '../widgets/background_gradient.dart';
import '../widgets/fruit_grid.dart';
import '../widgets/score_bounce.dart';
import '../widgets/timer_ring.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late final GameController _controller;
  int _lastTimeUpTick = 0;

  void _onControllerChanged() {
    final currentTick = _controller.timeUpTick;
    if (currentTick == _lastTimeUpTick) return;

    _lastTimeUpTick = currentTick;

    if (!mounted) return;
    if (currentTick <= 0) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_controller.timeUpMessage),
        duration: const Duration(milliseconds: 950),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _controller = context.read<GameController>();
    _lastTimeUpTick = _controller.timeUpTick;

    _controller.addListener(_onControllerChanged);

    // Démarre une nouvelle partie à l'entrée sur l'écran.
    // (La génération du tour est gérée par `startGame()`).
    _controller.startGame();
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundGradient(
        child: SafeArea(
          child: Consumer<GameController>(
            builder: (context, controller, _) {
              final target = controller.targetFruit;

              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ScoreBounce(score: controller.score),
                        TimerRing(
                          remainingSeconds: controller.remainingSeconds,
                          totalSeconds: 30,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Fruit à trouver',
                          style: Theme.of(context).textTheme.labelMedium
                              ?.copyWith(
                                color: Colors.white.withOpacity(0.75),
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.07),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.18),
                            ),
                          ),
                          child: Row(
                            children: [
                              if (target != null)
                                SizedBox(
                                  height: 40,
                                  child: Image.asset(
                                    target.imageAssetPath,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Icon(
                                        Icons.image_outlined,
                                        color: Colors.white.withOpacity(0.7),
                                      );
                                    },
                                  ),
                                )
                              else
                                Icon(
                                  Icons.hourglass_empty_rounded,
                                  color: Colors.white.withOpacity(0.7),
                                ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Text(
                                  target?.displayName ??
                                      'Préparation du tour...',
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.w800,
                                        color: Colors.white,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: FruitGrid(
                      options: controller.options,
                      inputLocked: controller.inputLocked,
                      flashIndex: controller.flashIndex,
                      flashNonce: controller.flashNonce,
                      shakeIndex: controller.shakeIndex,
                      shakeNonce: controller.shakeNonce,
                      onTapFruit: controller.onFruitTap,
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

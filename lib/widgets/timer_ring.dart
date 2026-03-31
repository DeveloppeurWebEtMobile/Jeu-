import 'package:flutter/material.dart';

class TimerRing extends StatelessWidget {
  final int remainingSeconds;
  final int totalSeconds;
  final double size;

  const TimerRing({
    super.key,
    required this.remainingSeconds,
    required this.totalSeconds,
    this.size = 64,
  });

  @override
  Widget build(BuildContext context) {
    final progress = totalSeconds <= 0
        ? 0.0
        : (remainingSeconds / totalSeconds).clamp(0.0, 1.0);

    return TweenAnimationBuilder<double>(
      key: ValueKey<int>(remainingSeconds),
      tween: Tween<double>(begin: progress, end: progress),
      duration: const Duration(milliseconds: 350),
      builder: (context, value, _) {
        return SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(
                value: value,
                strokeWidth: 7,
                backgroundColor: Colors.white.withOpacity(0.12),
                valueColor: AlwaysStoppedAnimation<Color>(
                  Colors.white.withOpacity(0.95),
                ),
              ),
              Text(
                '$remainingSeconds',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

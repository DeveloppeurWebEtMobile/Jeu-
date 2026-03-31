import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

class ScoreBounce extends StatelessWidget {
  final int score;

  const ScoreBounce({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Score',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: Colors.white.withOpacity(0.75),
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        BounceIn(
          key: ValueKey<int>(score),
          duration: const Duration(milliseconds: 450),
          child: Text(
            '$score',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: 0.3,
            ),
          ),
        ),
      ],
    );
  }
}

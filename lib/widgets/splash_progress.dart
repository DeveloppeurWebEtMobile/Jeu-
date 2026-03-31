import 'package:flutter/material.dart';

class SplashProgress extends StatelessWidget {
  final AnimationController controller;

  const SplashProgress({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return SizedBox(
          height: 44,
          width: 44,
          child: CircularProgressIndicator(
            value: controller.value,
            strokeWidth: 6,
            backgroundColor: Colors.white.withOpacity(0.12),
            valueColor: AlwaysStoppedAnimation<Color>(
              Colors.white.withOpacity(0.95),
            ),
          ),
        );
      },
    );
  }
}

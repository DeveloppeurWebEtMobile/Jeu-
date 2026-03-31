import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

import '../widgets/splash_logo.dart';
import '../widgets/background_gradient.dart';
import '../widgets/splash_progress.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    _controller.forward();

    // Transition automatique vers l'onboarding.
    Future<void>.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const OnboardingScreen()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundGradient(
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(),
              Expanded(
                flex: 2,
                child: Center(
                  child: FadeIn(
                    duration: const Duration(milliseconds: 900),
                    child: const SplashLogo(),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SplashProgress(controller: _controller),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }
}

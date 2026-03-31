import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/background_gradient.dart';
import '../widgets/page_dots.dart';
import '../widgets/vibrant_start_button.dart';
import 'accueil.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final slides = <_OnboardingSlideData>[
      _OnboardingSlideData(
        title: 'Trouve le bon fruit',
        description:
            'Une seule carte contient le fruit cible. Le but: le repérer et cliquer dessus.',
        icon: Icons.local_florist,
        accent: const Color(0xFF22C55E),
      ),
      _OnboardingSlideData(
        title: 'Score rapide',
        description:
            'Bonne réponse: +5 points. Mauvaise réponse: -3 points (sans descendre sous 0).',
        icon: Icons.scoreboard,
        accent: const Color(0xFF60A5FA),
      ),
      _OnboardingSlideData(
        title: '60 secondes chrono',
        description:
            'Le timer démarre à chaque partie. Quand il atteint 0, le score repasse à 0 et une nouvelle partie commence.',
        icon: Icons.timer,
        accent: const Color(0xFF7C3AED),
      ),
    ];

    return Scaffold(
      body: BackgroundGradient(
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 12),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: slides.length,
                  physics: const BouncingScrollPhysics(),
                  onPageChanged: (index) {
                    setState(() => _currentPage = index);
                  },
                  itemBuilder: (context, index) {
                    final slide = slides[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _OnboardingIllustration(
                              icon: slide.icon,
                              accent: slide.accent,
                            ),
                            const SizedBox(height: 28),
                            Text(
                              slide.title,
                              style: Theme.of(context).textTheme.headlineSmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.2,
                                  ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 14),
                            Text(
                              slide.description,
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: Colors.white.withOpacity(0.85),
                                    fontFamily:
                                        GoogleFonts.poppins().fontFamily,
                                  ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
              PageDots(count: slides.length, currentIndex: _currentPage),
              const SizedBox(height: 18),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 14,
                ),
                child: VibrantStartButton(
                  text: 'Commencer',
                  onPressed: () {
                    final isLast = _currentPage == slides.length - 1;
                    if (isLast) {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute<void>(
                          builder: (_) => const HomePage(),
                        ),
                      );
                    } else {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 450),
                        curve: Curves.easeOutCubic,
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingIllustration extends StatelessWidget {
  final IconData icon;
  final Color accent;

  const _OnboardingIllustration({required this.icon, required this.accent});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      height: 240,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withOpacity(0.15)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Center(
        child: Container(
          width: 140,
          height: 140,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                accent.withOpacity(0.95),
                const Color(0xFF7C3AED).withOpacity(0.95),
              ],
            ),
            borderRadius: BorderRadius.circular(42),
            boxShadow: [
              BoxShadow(
                color: accent.withOpacity(0.35),
                blurRadius: 18,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Icon(icon, color: Colors.white, size: 68),
        ),
      ),
    );
  }
}

class _OnboardingSlideData {
  final String title;
  final String description;
  final IconData icon;
  final Color accent;

  const _OnboardingSlideData({
    required this.title,
    required this.description,
    required this.icon,
    required this.accent,
  });
}

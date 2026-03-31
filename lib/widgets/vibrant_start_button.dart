import 'package:flutter/material.dart';

class VibrantStartButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool enabled;

  const VibrantStartButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: enabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF7C3AED),
          elevation: 10,
          shadowColor: const Color(0xFF7C3AED).withOpacity(0.45),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: 0.2,
          ),
        ),
        child: Text(text),
      ),
    );
  }
}

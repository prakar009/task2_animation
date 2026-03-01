import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AnimatedLine extends StatelessWidget {
  final String text;
  final int index;

  const AnimatedLine({
    super.key,
    required this.text,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {

    final bool isFirst = index == 0;

    final double size = isFirst ? 72 : 42;

    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 800 + (index * 200)),
      tween: Tween(begin: 0.0, end: 1.0),
      curve: Curves.easeOutQuint,
      builder: (_, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(200 * (1 - value), 0),
            child: child,
          ),
        );
      },
      child: Text(
        text.trim(),
        style: GoogleFonts.outfit(
          fontSize: size,
          fontWeight: isFirst ? FontWeight.w800 : FontWeight.w700,
          color: Colors.white,
          height: 0.95,
          letterSpacing: -1.2,
        ),
      ),
    );
  }
}
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/models/slide_model.dart';
import 'animated_line.dart';

class SlideView extends StatefulWidget {
  final SlideData slide;
  const SlideView({super.key, required this.slide});

  @override
  State<SlideView> createState() => _SlideViewState();
}

class _SlideViewState extends State<SlideView> {
  bool _isShown = false;
  bool _isMorphed = false;

  Timer? _showTimer;
  Timer? _morphTimer;

  @override
  void initState() {
    super.initState();

    _showTimer = Timer(const Duration(milliseconds: 300), () {
      if (!mounted) return;
      setState(() => _isShown = true);
    });

    _morphTimer = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      setState(() => _isMorphed = true);
    });
  }

  @override
  void dispose() {
    _showTimer?.cancel();
    _morphTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: widget.slide.bgColor,
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 800),
            style: GoogleFonts.outfit(
            fontSize: 42,    
            fontWeight: FontWeight.w700,
            color: _isMorphed
                ? Colors.black.withOpacity(0.75)
                : Colors.white,
            height: 1.05,       
            letterSpacing: -0.4,
          ),
            
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 1000),
              curve: Curves.easeOutCubic,
              transform: Matrix4.translationValues(
                0,
                _isMorphed ? -20 : (_isShown ? 0 : 50),
                0,
              ),
              child: Text(widget.slide.question),
            ),
          ),
          const SizedBox(height: 15),
          if (_isMorphed)
            ...widget.slide.answer
                .split('\n')
                .asMap()
                .entries
                .map((e) => Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: AnimatedLine(
                        text: e.value,
                        index: e.key,
                      ),
                    )),
        ],
      ),
    );
  
  }
}
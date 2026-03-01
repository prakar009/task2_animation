import 'package:flutter/material.dart';

class SlideData {
  final String question;
  final String answer;
  final Color bgColor;

  SlideData({
    required this.question,
    required this.answer,
    required this.bgColor,
  });

static List<SlideData> appSlides = [

  SlideData(
    question: "How much\nof my earnings\ndo I get to keep?",
    answer: "100%.\nWe charge zero\ncommission on\nyour sales.",
    bgColor: const Color(0xFF27AE60),
  ),

  SlideData(
    question: "Will I get paid\non time,\nand is it safe?",
    answer: "Always.\nPayments are\nsecure and\non-time,\nevery time.",
    bgColor: const Color(0xFF2980B9),
  ),

  SlideData(
    question: "Can I reach more\ncustomers beyond\nmy area?",
    answer: "Yes!\nWe deliver to\n20,000+ pin codes\nacross India.",
    bgColor: const Color(0xFF8E44AD),
  ),

  SlideData(
    question: "What if most of my sales happen offline?",
    answer: "No worries\noffline exposure is\npart of the plan.",
    bgColor: const Color(0xFFE67E22),
  ),

  SlideData(
    question: "How do I minimize\nreturns and losses?",
    answer: "With us,\nyou get fewer\nreturns and\nmore profit.",
    bgColor: const Color(0xFFE74C3C),
  ),
];
}
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/slide_model.dart';
import '../../providers/carousel_provider.dart';
import '../widgets/slide_view.dart';
import '../widgets/skip_button.dart';

class CarouselScreen extends StatefulWidget {
  const CarouselScreen({super.key});

  @override
  State<CarouselScreen> createState() => _CarouselScreenState();
}

class _CarouselScreenState extends State<CarouselScreen> {
  final PageController _controller = PageController();
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _timer = Timer.periodic(const Duration(seconds: 8), (_) {
      context.read<CarouselProvider>().nextSlide();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CarouselProvider>(
      builder: (_, provider, __) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_controller.hasClients) {
            _controller.animateToPage(
              provider.index,
              duration: const Duration(milliseconds: 900),
              curve: Curves.easeInOutQuart,
            );
          }
        });

        return Scaffold(
          body: Stack(
            children: [
              PageView.builder(
                controller: _controller,
                scrollDirection: Axis.vertical,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (_, i) {
                  final slide =
                      SlideData.appSlides[i % SlideData.appSlides.length];
                  return SlideView(slide: slide);
                },
              ),
              SkipButton(
                onTap: () {
                  context.read<CarouselProvider>().nextSlide();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }
}
import 'package:flutter/material.dart';

class CarouselProvider extends ChangeNotifier {
  int _index = 0;

  int get index => _index;

  void nextSlide() {
    _index++;
    notifyListeners();
  }

  void jumpTo(int i) {
    _index = i;
    notifyListeners();
  }
}
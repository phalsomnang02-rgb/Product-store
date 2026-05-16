import 'package:flutter/material.dart';

class CounterLogic extends ChangeNotifier{
  // notifier : the teller
  int _counter = 0;
  // int get counter {
  //   return _counter;
  // }

  int get counter => _counter;
  void decrease() {
    _counter--;
    notifyListeners();
  }

  void increase() {
    _counter++;
    notifyListeners();
  }
}
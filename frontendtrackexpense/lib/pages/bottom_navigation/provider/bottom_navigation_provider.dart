import 'package:flutter/foundation.dart';

class BottomNavigationProvider extends ChangeNotifier {
  int _index = 0;

  int get index => _index;

  void toggleIndex(int value) {
    if (_index == value) return;
    _index = value;
    notifyListeners();
  }
}

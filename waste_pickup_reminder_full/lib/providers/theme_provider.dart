import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  bool dark = false;
  void toggle() { dark = !dark; notifyListeners(); }
}

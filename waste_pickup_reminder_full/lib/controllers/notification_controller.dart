import 'package:flutter/material.dart';

class NotificationController extends ChangeNotifier {
  bool enabled = true;
  void toggle(bool v) {
    enabled = v;
    notifyListeners();
  }
}

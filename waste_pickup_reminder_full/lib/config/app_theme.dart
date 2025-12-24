import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    primarySwatch: Colors.green,
    scaffoldBackgroundColor: Colors.grey[50],
    appBarTheme: const AppBarTheme(elevation: 1),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(elevation: 4),
  );
}

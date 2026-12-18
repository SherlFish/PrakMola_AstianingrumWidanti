import 'package:flutter/material.dart';

class AppTheme {
  static const Color gmailBiru = Color(0xFF0B57D0);

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: gmailBiru,
      brightness: Brightness.light,
      surface: Colors.white,
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: gmailBiru,
      brightness: Brightness.dark,
    ),
  );
}

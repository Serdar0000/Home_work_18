import 'package:flutter/material.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
    ),
    cardTheme: CardThemeData(
      color: const Color.fromARGB(222, 255, 224, 224),
    ),
    textTheme: TextTheme(
      bodyMedium: TextStyle(
        fontSize: 20.0,
        fontWeight: FontWeight.bold,
        color: Colors.black38,
      ),
    ),
  );

  static final darkTheme = ThemeData(
    scaffoldBackgroundColor: Colors.black,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.black,
    ),
    cardTheme: CardThemeData(
      color: const Color.fromARGB(221, 255, 255, 255),
    ),
    textTheme: TextTheme(
      bodyMedium: TextStyle(
        fontSize: 20.0,
        fontWeight: FontWeight.bold,
        color: const Color.fromARGB(255, 255, 255, 255),
      ),
    ),
  );
}
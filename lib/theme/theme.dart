import 'package:flutter/material.dart';

ThemeData buildAppTheme() {
  return ThemeData(
    primaryColor: Colors.teal,
    scaffoldBackgroundColor: Colors.white,

    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.teal,
      elevation: 0,
    ),

    textTheme: const TextTheme(
      bodyMedium: TextStyle(fontSize: 18, color: Colors.grey),
      headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
    ),

    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        foregroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.disabled)) return Colors.grey;
          return Colors.teal;
        }),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: Colors.teal,
      ),
    ),

    iconTheme: const IconThemeData(color: Colors.teal),

    inputDecorationTheme: const InputDecorationTheme(
      labelStyle: TextStyle(color: Colors.teal),
      border: OutlineInputBorder(),
    ),

    cardTheme: CardThemeData(
      color: Colors.grey.shade200,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
    ),

    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.teal,
      secondary: Colors.orangeAccent,
      surface: Color(0x33FFC107),
    ),

  );
}
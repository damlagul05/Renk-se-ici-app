import 'package:flutter/material.dart';

class apptheme {
  static ThemeData theme = ThemeData(
    primarySwatch: Colors.teal,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.tealAccent,
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.brown),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(8),
        ),
      ),
    ),
  );
}

import 'package:flutter/material.dart';

/// Chapter11: Persisting Data
///
enum AppThemes { light, dark }
//Themes definitions
ThemeData defaultTheme = ThemeData(
  // Define the default brightness and colors for the overall app.
  brightness: Brightness.light,
  primaryColor: Colors.blue,
  colorScheme: ColorScheme.fromSwatch().copyWith(
    secondary: Colors.lightBlueAccent, // menggantikan accentColor
  ),
  appBarTheme: AppBarTheme(
    color: Colors.blue,
    iconTheme: IconThemeData(
      color: Colors.white,
    ),
  ),
);

ThemeData pinkTheme = ThemeData(
  // Define the default brightness and colors for the overall app.
  brightness: Brightness.light,
  primaryColor: Colors.pink,
  colorScheme: ColorScheme.fromSwatch(
    primarySwatch: Colors.pink,
  ).copyWith(
    secondary: Colors.pinkAccent, // pengganti accentColor
  ),
);

ThemeData darkTheme = ThemeData(
  //   // Define the default brightness and colors for the overall app.
  brightness: Brightness.dark,
  primaryColor: Colors.orange,
  colorScheme: ColorScheme.fromSwatch(
    brightness: Brightness.dark,
    primarySwatch: Colors.orange,
  ).copyWith(
    secondary: Colors.yellowAccent, // pengganti accentColor
  ),
);

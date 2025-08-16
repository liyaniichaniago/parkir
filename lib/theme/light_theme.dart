import 'package:flutter/material.dart';

ThemeData light = ThemeData(
  fontFamily: 'Roboto',
  splashColor: const Color.fromARGB(251, 140, 226, 255),
  hoverColor: Colors.white,
  primaryColor: Colors.blue,
  canvasColor: const Color.fromARGB(255, 43, 43, 48),
  secondaryHeaderColor: const Color(0xFF000743),
  disabledColor: const Color(0xFFA0A4A8),
  brightness: Brightness.light,
  hintColor: const Color(0xFF000743),
  cardColor: const Color.fromARGB(255, 244, 238, 224),
  colorScheme: const ColorScheme.light(
          primary: Color(0xFF8CE2FB), secondary: Color(0xFF8CE2FB))
      .copyWith(error: const Color(0xFFE84D4F)),
);

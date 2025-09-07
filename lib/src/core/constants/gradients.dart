import 'package:flutter/material.dart';

sealed class Gradients {
  Gradients._();

  static const orangeAndRed = LinearGradient(
    colors: [
      Color(0xFFDFB22C),
      Color(0xFFEC474E),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const lightGreenEndBlue = LinearGradient(
    colors: [
      Color(0xFF59C595),
      Color(0xFF4DA3DF),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const pinkEndBlue = LinearGradient(
    colors: [
      Color(0xFFEA238F),
      Color(0xFF4047A4),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const lightBlueEndBlue = LinearGradient(
    colors: [
      Color(0xFF4DA3DF),
      Color(0xFF4C52AD),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const pinkEndOrange = LinearGradient(
    colors: [
      Color(0xFFD332A1),
      Color(0xFFF68C4B),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const greenEndBlue = LinearGradient(
    colors: [
      Color(0xFF67C650),
      Color(0xFF406CBE),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

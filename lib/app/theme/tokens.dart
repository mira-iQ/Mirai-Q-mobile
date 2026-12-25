import 'package:flutter/material.dart';

/// Colour tokens taken from the Mirai-Q logo: signal blue fading into a
/// near-black ink. The background is a cool light grey, never pure white.
class MQColors {
  MQColors._();

  static const Color mist = Color(0xFFECEFF2); // app background
  static const Color surface = Color(0xFFF6F8F9); // raised panels and fields
  static const Color ink = Color(0xFF150F1B); // text, taken from the logo tail
  static const Color signal = Color(0xFF2F95DA); // logo blue
  static const Color deep = Color(0xFF1B5F94); // buttons, focus, selection
  static const Color rule = Color(0xFFC5CED6); // borders and dividers
  static const Color muted = Color(0xFF55606B); // secondary text
  static const Color danger = Color(0xFFB3261E);
  static const Color ok = Color(0xFF1F7A4D);
  static const Color press = Color(0x1A150F1B); // pressed feedback

  // Subject accents
  static const Color math = signal;
  static const Color english = Color(0xFF9A6A12);
  static const Color science = Color(0xFF2E7D5B);
}

class MQSpace {
  MQSpace._();
  static const double xs = 4;
  static const double s = 8;
  static const double m = 16;
  static const double l = 24;
  static const double xl = 32;
}

class MQRadius {
  MQRadius._();
  static const double base = 4;
  static const BorderRadius all = BorderRadius.all(Radius.circular(base));
}

class MQFont {
  MQFont._();
  static const String family = 'SchibstedGrotesk';
}

TextStyle mqStyle({
  required double size,
  required double height,
  int weight = 400,
  Color color = MQColors.ink,
  double spacing = 0,
}) {
  final index = ((weight / 100).round() - 1).clamp(0, 8);
  return TextStyle(
    fontFamily: MQFont.family,
    fontSize: size,
    height: height / size,
    fontWeight: FontWeight.values[index],
    fontVariations: [FontVariation('wght', weight.toDouble())],
    letterSpacing: spacing,
    color: color,
  );
}

/// Type scale. Nothing is smaller than 13sp.
class MQText {
  MQText._();

  static TextStyle get display =>
      mqStyle(size: 32, height: 38, weight: 700, spacing: -0.6);
  static TextStyle get title =>
      mqStyle(size: 22, height: 28, weight: 650, spacing: -0.2);
  static TextStyle get body => mqStyle(size: 16, height: 24, weight: 450);
  static TextStyle get bodyMuted =>
      mqStyle(size: 16, height: 24, weight: 450, color: MQColors.muted);
  static TextStyle get label => mqStyle(size: 14, height: 20, weight: 600);
  static TextStyle get labelMuted =>
      mqStyle(size: 14, height: 20, weight: 500, color: MQColors.muted);
  static TextStyle get caption =>
      mqStyle(size: 13, height: 18, weight: 500, color: MQColors.muted);
  static TextStyle get button => mqStyle(size: 16, height: 20, weight: 600);
}

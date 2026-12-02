import 'package:flutter/material.dart';

// The dark/light switch. false = light, true = dark.
final ValueNotifier<bool> isDarkMode = ValueNotifier<bool>(false);

class AppPalette {
  final Color screenBg;
  final Color primary;
  final Color textMain;
  final Color textMuted;
  final Color inputBg;
  final Color cardBorder;
  final Color badgeBg;
  final Color cardBg;

  const AppPalette({
    required this.screenBg,
    required this.primary,
    required this.textMain,
    required this.textMuted,
    required this.inputBg,
    required this.cardBorder,
    required this.badgeBg,
    required this.cardBg,
  });
}

// ---------- Light colors ----------
const oceanSkyLight = AppPalette(
  screenBg: Color(0xFFF6FAFE),
  primary: Color(0xFF2B8CEE),
  textMain: Color(0xFF102A43),
  textMuted: Color(0xFF627D98),
  inputBg: Color(0xFFEAF4FE),
  cardBorder: Color(0xFFB5DAFC),
  badgeBg: Color(0xFFE1F0FE),
  cardBg: Color(0xFFDCEEFF),
);

import 'package:flutter/material.dart';

import 'tokens.dart';

ThemeData buildAppTheme() {
  const scheme = ColorScheme(
    brightness: Brightness.light,
    primary: MQColors.deep,
    onPrimary: MQColors.surface,
    secondary: MQColors.signal,
    onSecondary: MQColors.ink,
    error: MQColors.danger,
    onError: MQColors.surface,
    surface: MQColors.mist,
    onSurface: MQColors.ink,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: MQColors.mist,
    fontFamily: MQFont.family,
    splashFactory: NoSplash.splashFactory,
    hoverColor: Colors.transparent,
    highlightColor: MQColors.press,
    dividerColor: MQColors.rule,
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: MQColors.deep,
      selectionColor: Color(0x332F95DA),
      selectionHandleColor: MQColors.deep,
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? MQColors.surface
            : MQColors.muted,
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? MQColors.deep
            : MQColors.mist,
      ),
      trackOutlineColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? MQColors.deep
            : MQColors.muted,
      ),
    ),
  );
}

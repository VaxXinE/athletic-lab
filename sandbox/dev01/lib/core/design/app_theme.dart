import 'package:flutter/material.dart';
import 'app_palette.dart';
import 'app_tokens.dart';

abstract final class AppTheme {
  static ThemeData build(Brightness brightness) {
    final p = brightness == Brightness.dark ? AppPalette.dark : AppPalette.light;
    final scheme = ColorScheme.fromSeed(seedColor: p.accent, brightness: brightness).copyWith(
      primary: p.accent, onPrimary: p.onAccent,
      primaryContainer: p.raised, onPrimaryContainer: p.text,
      secondary: p.accent, onSecondary: p.onAccent,
      secondaryContainer: p.raised, onSecondaryContainer: p.text,
      surface: p.surface, onSurface: p.text,
      onSurfaceVariant: p.muted, surfaceContainerHighest: p.raised,
      outline: p.border, error: p.danger, onError: p.canvas,
    );
    final base = ThemeData(
      useMaterial3: true, colorScheme: scheme,
      scaffoldBackgroundColor: p.canvas, canvasColor: p.canvas,
      dividerColor: p.border, applyElevationOverlayColor: false,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      visualDensity: VisualDensity.standard,
    );
    return base.copyWith(
      textTheme: base.textTheme.copyWith(
        displaySmall: AppTokens.display, headlineSmall: AppTokens.title,
        titleLarge: AppTokens.section, bodyLarge: AppTokens.body,
        bodyMedium: AppTokens.body, labelLarge: AppTokens.label,
        bodySmall: AppTokens.caption,
      ).apply(bodyColor: p.text, displayColor: p.text),
      filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(
        backgroundColor: p.accent, foregroundColor: p.onAccent,
        minimumSize: const Size(0, AppTokens.primaryActionMinHeight),
        padding: const EdgeInsets.all(AppTokens.spaceLg),
        textStyle: AppTokens.label,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTokens.radiusControl)),
      )),
      outlinedButtonTheme: OutlinedButtonThemeData(style: OutlinedButton.styleFrom(
        foregroundColor: p.text, side: BorderSide(color: p.border),
        minimumSize: const Size(0, AppTokens.touchMin),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTokens.radiusControl)),
      )),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: p.surface, surfaceTintColor: Colors.transparent,
        indicatorColor: p.accent, elevation: 0,
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) =>
          AppTokens.caption.copyWith(
            color: states.contains(WidgetState.selected) ? p.text : p.muted,
            fontWeight: states.contains(WidgetState.selected) ? FontWeight.w600 : FontWeight.w400,
          )),
        iconTheme: WidgetStateProperty.resolveWith<IconThemeData>((states) =>
          IconThemeData(color: states.contains(WidgetState.selected) ? p.onAccent : p.muted, size: AppTokens.icon)),
      ),
    );
  }
}

import 'package:athletic_lab_dev01/core/design/app_palette.dart';
import 'package:athletic_lab_dev01/core/design/app_theme.dart';
import 'package:athletic_lab_dev01/core/design/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('all UX05 colors', () {
    expect(AppPalette.dark.canvas, const Color(0xFF101417));
    expect(AppPalette.dark.surface, const Color(0xFF191F24));
    expect(AppPalette.dark.raised, const Color(0xFF222A30));
    expect(AppPalette.dark.text, const Color(0xFFF4F6F5));
    expect(AppPalette.dark.muted, const Color(0xFFB8C2C5));
    expect(AppPalette.dark.border, const Color(0xFF728087));
    expect(AppPalette.dark.accent, const Color(0xFFC7F45A));
    expect(AppPalette.dark.onAccent, const Color(0xFF172208));
    expect(AppPalette.dark.success, const Color(0xFF75D9A2));
    expect(AppPalette.dark.warning, const Color(0xFFFFD078));
    expect(AppPalette.dark.danger, const Color(0xFFFF9B9B));
    expect(AppPalette.dark.info, const Color(0xFF9CCBFF));
    expect(AppPalette.dark.focus, const Color(0xFFC7F45A));
    expect(AppPalette.light.canvas, const Color(0xFFF4F6F2));
    expect(AppPalette.light.surface, const Color(0xFFFFFFFF));
    expect(AppPalette.light.raised, const Color(0xFFE8EDE7));
    expect(AppPalette.light.text, const Color(0xFF18211C));
    expect(AppPalette.light.muted, const Color(0xFF4B5B52));
    expect(AppPalette.light.border, const Color(0xFF6E7E74));
    expect(AppPalette.light.accent, const Color(0xFF315E0C));
    expect(AppPalette.light.onAccent, const Color(0xFFFFFFFF));
    expect(AppPalette.light.success, const Color(0xFF17633D));
    expect(AppPalette.light.warning, const Color(0xFF805000));
    expect(AppPalette.light.danger, const Color(0xFFA52632));
    expect(AppPalette.light.info, const Color(0xFF205C9C));
    expect(AppPalette.light.focus, const Color(0xFF315E0C));
  });
  test('theme bindings', () {
    for (final brightness in Brightness.values) {
      final p = brightness == Brightness.dark ? AppPalette.dark : AppPalette.light;
      final theme = AppTheme.build(brightness);
      expect(theme.colorScheme.primary, p.accent);
      expect(theme.colorScheme.onPrimary, p.onAccent);
      expect(theme.scaffoldBackgroundColor, p.canvas);
      expect(theme.colorScheme.onSurface, p.text);
    }
  });
  test('touch and layout tokens', () {
    expect(AppTokens.touchMin, 48);
    expect(AppTokens.primaryActionMinHeight, 56);
    expect(AppTokens.pageInset, 16);
    expect(AppTokens.contentMaxWidth, 640);
  });
}

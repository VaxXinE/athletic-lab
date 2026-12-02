import 'dart:ui' show FontFeature;
import 'package:flutter/material.dart';

abstract final class AppTokens {
  static const double spaceXs = 4;
  static const double spaceSm = 8;
  static const double spaceMd = 12;
  static const double spaceLg = 16;
  static const double spaceXl = 24;
  static const double spaceXxl = 32;
  static const double spaceSection = 40;
  static const double spaceHero = 48;
  static const double radiusSmall = 8;
  static const double radiusControl = 12;
  static const double radiusPanel = 16;
  static const double radiusLarge = 24;
  static const double radiusPill = 999;
  static const double touchMin = 48;
  static const double primaryActionMinHeight = 56;
  static const double icon = 24;
  static const double iconSmall = 20;
  static const double focusOutline = 2;
  static const double focusOffset = 2;
  static const double pageInset = 16;
  static const double wideInset = 24;
  static const double contentMaxWidth = 640;
  static const fastMs = Duration(milliseconds: 120);
  static const normalMs = Duration(milliseconds: 180);
  static const slowMs = Duration(milliseconds: 240);
  static const reducedMs = Duration(milliseconds: 0);

  static const display = TextStyle(
    fontSize: 32,
    height: 40 / 32,
    fontWeight: FontWeight.w700,
  );

  static const title = TextStyle(
    fontSize: 24,
    height: 32 / 24,
    fontWeight: FontWeight.w700,
  );

  static const section = TextStyle(
    fontSize: 20,
    height: 28 / 20,
    fontWeight: FontWeight.w600,
  );

  static const body = TextStyle(
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w400,
  );

  static const label = TextStyle(
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w600,
  );

  static const caption = TextStyle(
    fontSize: 12,
    height: 18 / 12,
    fontWeight: FontWeight.w400,
  );

  static const metric = TextStyle(
    fontSize: 40,
    height: 48 / 40,
    fontWeight: FontWeight.w700,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const timer = TextStyle(
    fontSize: 48,
    height: 56 / 48,
    fontWeight: FontWeight.w700,
    fontFeatures: [FontFeature.tabularFigures()],
  );
}

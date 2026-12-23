import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color primary = Colors.indigo;
  static const Color secondary = Colors.indigoAccent;
  static const Color error = Colors.red;
  static const Color success = Colors.green;
  static const Color whiteColor = Colors.white;
  static const Color blackColor = Colors.black;
  static const Color greyColor = Colors.grey;

  static Color textPrimary(BuildContext c) => Theme.of(c).brightness == Brightness.dark ? Colors.grey.shade100 : Colors.grey.shade900;
  static Color textSecondary(BuildContext c) => Theme.of(c).brightness == Brightness.dark ? Colors.grey.shade300 : Colors.grey.shade600;
  static Color subtitle(BuildContext c) => textSecondary(c);
  static Color containerBackground(BuildContext c) => Theme.of(c).brightness == Brightness.dark ? Colors.grey.shade900 : AppColors.whiteColor;
  static Color border(BuildContext c) => Theme.of(c).brightness == Brightness.dark ? Colors.grey.shade700 : Colors.grey.shade200;
  static Color button(BuildContext c) => primary;
  static Color fieldColor(BuildContext c) => textFieldFill(c);
  static Color hintColor(BuildContext c) => Theme.of(c).brightness == Brightness.dark ? Colors.grey.shade600 : Colors.grey.shade400;
  static Color textFieldFill(BuildContext c) => Theme.of(c).brightness == Brightness.dark ? Colors.grey.shade800 : Colors.grey.shade100;
  // Additional theme-linked colors
  static Color appBackground(BuildContext c) => containerBackground(c);
  static Color showDialougeBackground(BuildContext c) => Theme.of(c).brightness == Brightness.dark ? Colors.grey.shade900 : Colors.black.withValues(alpha: 0.5);
  static Color flushbarColor(BuildContext c) => Theme.of(c).brightness == Brightness.dark ? Colors.grey.shade700 : Colors.grey.shade200;

///navigation Bar
  static Color navBar(BuildContext c) =>
      Theme.of(c).brightness == Brightness.dark ? Colors.grey.shade800 : Colors.white;
  static Color navBarFor(Brightness b) => b == Brightness.dark ? Colors.red : Colors.green;

}
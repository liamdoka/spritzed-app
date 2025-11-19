import 'package:flutter/material.dart';

extension ThemeContext on BuildContext {
  ColorScheme get colors => .of(this);
  TextTheme get fonts => .of(this);
}

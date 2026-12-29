import 'package:flutter/material.dart';

import 'package:flutterbase/theme/dark_themes.dart';
import 'package:flutterbase/theme/light_themes.dart';

class AppTheme {
  static ThemeData get lightTheme => buildLightTheme();
  static ThemeData get darkTheme => buildDarkTheme();
}

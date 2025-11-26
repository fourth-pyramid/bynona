import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// App text styles with responsive sizing
class AppTextStyles {
  AppTextStyles();

  TextStyle get title =>
      GoogleFonts.cairo(fontSize: 24, fontWeight: FontWeight.w600);

  TextStyle get headlineLarge =>
      GoogleFonts.cairo(fontSize: 32, fontWeight: FontWeight.bold);

  TextStyle get headlineMedium =>
      GoogleFonts.cairo(fontSize: 24, fontWeight: FontWeight.bold);

  TextStyle get headlineSmall =>
      GoogleFonts.cairo(fontSize: 20, fontWeight: FontWeight.bold);

  TextStyle get titleLarge =>
      GoogleFonts.cairo(fontSize: 20, fontWeight: FontWeight.w600);

  TextStyle get titleMedium =>
      GoogleFonts.cairo(fontSize: 18, fontWeight: FontWeight.w500);

  TextStyle get titleSmall => GoogleFonts.cairo(fontSize: 16);

  TextStyle get bodyLarge => GoogleFonts.cairo(fontSize: 16);

  TextStyle get bodyMedium => GoogleFonts.cairo(fontSize: 14);

  TextStyle get bodySmall => GoogleFonts.cairo(fontSize: 12);

  TextStyle get labelLarge => GoogleFonts.cairo(fontSize: 16);

  TextStyle get labelMedium => GoogleFonts.cairo(fontSize: 14);

  TextStyle get labelSmall => GoogleFonts.cairo(fontSize: 10);
}

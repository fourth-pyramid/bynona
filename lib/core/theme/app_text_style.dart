import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// App text styles with responsive sizing
class AppTextStyles {
  AppTextStyles();

  TextStyle get title =>
      GoogleFonts.cairo(fontSize: 24.toSp, fontWeight: FontWeight.w600);

  TextStyle get headlineLarge =>
      GoogleFonts.cairo(fontSize: 32.toSp, fontWeight: FontWeight.bold);

  TextStyle get headlineMedium =>
      GoogleFonts.cairo(fontSize: 24.toSp, fontWeight: FontWeight.bold);

  TextStyle get headlineSmall =>
      GoogleFonts.cairo(fontSize: 20.toSp, fontWeight: FontWeight.bold);

  TextStyle get titleLarge =>
      GoogleFonts.cairo(fontSize: 20.toSp, fontWeight: FontWeight.w600);

  TextStyle get titleMedium =>
      GoogleFonts.cairo(fontSize: 18.toSp, fontWeight: FontWeight.w500);

  TextStyle get titleSmall => GoogleFonts.cairo(fontSize: 16.toSp);

  TextStyle get bodyLarge => GoogleFonts.cairo(fontSize: 16.toSp);

  TextStyle get bodyMedium => GoogleFonts.cairo(fontSize: 14.toSp);

  TextStyle get bodySmall => GoogleFonts.cairo(fontSize: 12.toSp);

  TextStyle get labelLarge => GoogleFonts.cairo(fontSize: 16.toSp);

  TextStyle get labelMedium => GoogleFonts.cairo(fontSize: 14.toSp);

  TextStyle get labelSmall => GoogleFonts.cairo(fontSize: 10.toSp);
}

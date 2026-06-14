import 'package:bynona/core/theme/app_colors.dart' show AppColors;
import 'package:bynona/core/theme/app_text_style.dart' show AppTextStyles;
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart' show GoogleFonts;

/// App theme configurations
class AppThemeFactory {
  ThemeData get lightTheme => _buildLightTheme();
  ThemeData get darkTheme => _buildDarkTheme();

  ThemeData _buildLightTheme() {
    final textStyles = AppTextStyles();

    return ThemeData(
      brightness: Brightness.light,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.scaffoldColor,
      fontFamily: GoogleFonts.cairo().fontFamily,
      appBarTheme: AppBarTheme(
        toolbarHeight: 60.toH,
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.black,
        foregroundColor: AppColors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: textStyles.bodySmall.copyWith(
          color: Colors.white,
          fontSize: 20,
        ),
      ),
      tabBarTheme: _lightTabBarTheme(textStyles),
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        secondary: AppColors.white,
        error: AppColors.errorLight,
        onSecondary: AppColors.black87,
        onSurface: AppColors.black87,
      ),
      textTheme: _buildLightTextTheme(textStyles),
      sliderTheme: _lightSliderTheme,
      elevatedButtonTheme: _lightElevatedButtonTheme(textStyles),
      cardTheme: _cardTheme.copyWith(color: AppColors.lightCard),
      inputDecorationTheme: _lightInputDecorationTheme(textStyles),
      scrollbarTheme: _lightScrollbarTheme, // إضافة scrollbar theme
      snackBarTheme: _lightSnackBarTheme(textStyles),
    );
  }

  ThemeData _buildDarkTheme() {
    final textStyles = AppTextStyles();

    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.darkBackground,
      fontFamily: GoogleFonts.cairo().fontFamily,
      appBarTheme: AppBarTheme(
        surfaceTintColor: Colors.transparent,
        toolbarHeight: 60.toH,
        backgroundColor: Colors.black,
        foregroundColor: AppColors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: textStyles.bodySmall.copyWith(
          color: Colors.white,
          fontSize: 20,
        ),
      ),
      tabBarTheme: _darkTabBarTheme(textStyles),
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        secondary: AppColors.white,
        surface: AppColors.darkSurface,
        error: AppColors.errorDark,
        onPrimary: AppColors.white,
        onSecondary: AppColors.black87,
      ),
      textTheme: _buildDarkTextTheme(textStyles),
      sliderTheme: _darkSliderTheme,
      elevatedButtonTheme: _darkElevatedButtonTheme(textStyles),
      switchTheme: _switchTheme,
      cardTheme: _cardTheme.copyWith(color: AppColors.darkCard),
      inputDecorationTheme: _darkInputDecorationTheme(textStyles),
      scrollbarTheme: _darkScrollbarTheme,
      snackBarTheme: _darkSnackBarTheme(textStyles),
    );
  }

  // Tab Bar Themes
  TabBarThemeData _lightTabBarTheme(AppTextStyles styles) => TabBarThemeData(
    indicator: const BoxDecoration(
      border: Border(bottom: BorderSide(color: AppColors.white, width: 3)),
    ),
    labelColor: AppColors.white,
    unselectedLabelColor: AppColors.black54,
    labelStyle: styles.titleSmall.copyWith(fontWeight: FontWeight.bold),
    unselectedLabelStyle: styles.titleSmall.copyWith(
      fontWeight: FontWeight.normal,
    ),
    indicatorSize: TabBarIndicatorSize.label,
  );

  TabBarThemeData _darkTabBarTheme(AppTextStyles styles) => TabBarThemeData(
    indicator: const BoxDecoration(
      border: Border(bottom: BorderSide(color: AppColors.primary, width: 3)),
    ),
    labelColor: AppColors.white,
    unselectedLabelColor: Colors.white70,
    labelStyle: styles.titleSmall.copyWith(fontWeight: FontWeight.bold),
    unselectedLabelStyle: styles.titleSmall,
    indicatorSize: TabBarIndicatorSize.label,
  );

  // Text Themes
  TextTheme _buildLightTextTheme(AppTextStyles styles) =>
      GoogleFonts.cairoTextTheme().copyWith(
        headlineLarge: styles.headlineLarge.copyWith(color: AppColors.black87),
        headlineMedium: styles.headlineMedium.copyWith(
          color: AppColors.black87,
        ),
        headlineSmall: styles.headlineSmall.copyWith(color: AppColors.black87),
        titleLarge: styles.titleLarge.copyWith(color: AppColors.black87),
        titleMedium: styles.titleMedium.copyWith(color: AppColors.black87),
        titleSmall: styles.titleSmall.copyWith(color: AppColors.black87),
        bodyLarge: styles.bodyLarge.copyWith(color: AppColors.black87),
        bodyMedium: styles.bodyMedium.copyWith(color: AppColors.black54),
        bodySmall: styles.bodySmall.copyWith(color: AppColors.black54),
        labelLarge: styles.labelLarge.copyWith(color: AppColors.black87),
        labelMedium: styles.labelMedium.copyWith(color: AppColors.black54),
        labelSmall: styles.labelSmall.copyWith(color: AppColors.black54),
      );

  TextTheme _buildDarkTextTheme(AppTextStyles styles) =>
      GoogleFonts.cairoTextTheme().copyWith(
        headlineLarge: styles.headlineLarge.copyWith(color: AppColors.white),
        headlineMedium: styles.headlineMedium.copyWith(color: AppColors.white),
        headlineSmall: styles.headlineSmall.copyWith(color: AppColors.white),
        titleLarge: styles.titleLarge.copyWith(color: AppColors.white),
        titleMedium: styles.titleMedium.copyWith(color: AppColors.white),
        titleSmall: styles.titleSmall.copyWith(color: AppColors.white),
        bodyLarge: styles.bodyLarge.copyWith(color: AppColors.white),
        bodyMedium: styles.bodyMedium.copyWith(color: Colors.white70),
        bodySmall: styles.bodySmall.copyWith(color: Colors.white70),
        labelLarge: styles.labelLarge.copyWith(color: AppColors.white),
        labelMedium: styles.labelMedium.copyWith(color: Colors.white70),
      );

  // Component Themes
  static final SliderThemeData _lightSliderTheme = SliderThemeData(
    activeTrackColor: AppColors.primary,
    inactiveTrackColor: AppColors.lightInactiveTrack,
    thumbColor: AppColors.primary,
    thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8.toR),
  );

  static final SliderThemeData _darkSliderTheme = SliderThemeData(
    activeTrackColor: AppColors.primary,
    inactiveTrackColor: AppColors.darkInactiveTrack,
    thumbColor: AppColors.primary,
    thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8.toR),
  );

  ElevatedButtonThemeData _lightElevatedButtonTheme(AppTextStyles styles) =>
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          textStyle: styles.titleSmall,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.toR),
          ),
          elevation: 2,
        ),
      );

  SnackBarThemeData _lightSnackBarTheme(AppTextStyles styles) =>
      const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        elevation: 4,
        showCloseIcon: true,
      );
  SnackBarThemeData _darkSnackBarTheme(AppTextStyles styles) =>
      const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        elevation: 4,
        showCloseIcon: true,
      );

  ElevatedButtonThemeData _darkElevatedButtonTheme(AppTextStyles styles) =>
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary.withAlpha((0.2 * 255).toInt()),
          foregroundColor: AppColors.white,
          textStyle: styles.titleSmall,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.toR),
          ),
          elevation: 2,
        ),
      );

  static final CardThemeData _cardTheme = CardThemeData(
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.toR)),
  );

  InputDecorationTheme _lightInputDecorationTheme(AppTextStyles styles) =>
      InputDecorationTheme(
        filled: true,
        fillColor: AppColors.lightInputFill,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.toR),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.toR),
          borderSide: BorderSide(color: AppColors.primary, width: 2.toW),
        ),
        labelStyle: styles.titleMedium.copyWith(color: AppColors.black54),
        hintStyle: styles.titleMedium.copyWith(color: AppColors.black54),
      );

  InputDecorationTheme _darkInputDecorationTheme(AppTextStyles styles) =>
      InputDecorationTheme(
        filled: true,
        fillColor: AppColors.darkInputFill,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.toR),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.toR),
          borderSide: BorderSide(color: AppColors.primary, width: 2.toW),
        ),
        labelStyle: styles.bodyLarge.copyWith(color: Colors.white70),
      );

  static final SwitchThemeData _switchTheme = SwitchThemeData(
    thumbColor: WidgetStateProperty.resolveWith<Color>(
      (states) => states.contains(WidgetState.selected)
          ? AppColors.primary
          : Colors.grey.shade300,
    ),
    trackColor: WidgetStateProperty.resolveWith<Color>(
      (states) => states.contains(WidgetState.selected)
          ? AppColors.primary.withAlpha((0.3 * 255).toInt())
          : Colors.grey.shade600,
    ),
  );

  static final ScrollbarThemeData _lightScrollbarTheme = ScrollbarThemeData(
    thickness: WidgetStateProperty.all(8.toW),
    radius: Radius.circular(16.toR),
    thumbColor: WidgetStateProperty.all(
      AppColors.primary.withAlpha((0.5 * 255).toInt()),
    ),
    thumbVisibility: WidgetStateProperty.all(true),
    trackVisibility: WidgetStateProperty.all(true),

    crossAxisMargin: 2.0,
    mainAxisMargin: 4.0,
    minThumbLength: 50.0,
    interactive: true,
  );

  static final ScrollbarThemeData _darkScrollbarTheme = ScrollbarThemeData(
    thickness: WidgetStateProperty.all(8.toW),
    radius: Radius.circular(16.toR),
    thumbColor: WidgetStateProperty.all(
      AppColors.primary.withAlpha((0.7 * 255).toInt()),
    ),
    thumbVisibility: WidgetStateProperty.all(true),
    trackVisibility: WidgetStateProperty.all(true),

    crossAxisMargin: 2.0,
    mainAxisMargin: 4.0,
    minThumbLength: 50.0,
    interactive: true,
  );
}

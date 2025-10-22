import 'package:flutter/material.dart';
import 'package:maxfinderapp/core/theme/app_colors.dart';
import 'package:maxfinderapp/core/theme/text_styles.dart';
import 'package:maxfinderapp/core/theme/button_styles.dart';

class AppTheme {
  ThemeData getTheme() {
    return ThemeData(
      useMaterial3: true, // Enable Material 3
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor),
      elevatedButtonTheme: const ElevatedButtonThemeData(
        style: AppButtonStyles.elevatedButton,
      ),
      textTheme: TextTheme(
        bodyMedium: AppTextStyles.inputLabel,
        displayLarge: AppTextStyles.resultText,
      ),
      // debugShowCheckedModeBanner: false is usually set in MaterialApp, not ThemeData
    );
  }
}

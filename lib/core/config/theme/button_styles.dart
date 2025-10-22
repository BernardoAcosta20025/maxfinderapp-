import 'package:flutter/material.dart';
import 'package:maxfinderapp/app/config/theme/app_colors.dart';

class ButtonStyles {
  static const ButtonStyle elevatedButton = ButtonStyle(
    backgroundColor: MaterialStatePropertyAll(AppColors.primary),
    foregroundColor: MaterialStatePropertyAll(Colors.white),
    shape: MaterialStatePropertyAll(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(8),
        ),
      ),
    ),
  );
}

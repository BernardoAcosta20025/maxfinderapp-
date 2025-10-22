import 'package:flutter/material.dart';
import 'package:maxfinderapp/core/theme/app_colors.dart';

class AppButtonStyles {
  static const ButtonStyle elevatedButton = ButtonStyle(
    backgroundColor: MaterialStatePropertyAll(AppColors.primaryColor),
    foregroundColor: MaterialStatePropertyAll(Colors.white),
    padding: MaterialStatePropertyAll(EdgeInsets.symmetric(horizontal: 24, vertical: 12)),
    textStyle: MaterialStatePropertyAll(TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    shape: MaterialStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8)))),
  );
}

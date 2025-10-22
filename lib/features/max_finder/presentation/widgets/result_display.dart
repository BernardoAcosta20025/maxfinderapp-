import 'package:flutter/material.dart';
import 'package:maxfinderapp/core/theme/text_styles.dart'; // Import AppTextStyles

class ResultDisplay extends StatelessWidget {
  final String resultText;

  const ResultDisplay({super.key, required this.resultText});

  @override
  Widget build(BuildContext context) {
    return Text(
      resultText,
      style: AppTextStyles.resultText, // Applied resultText style
      textAlign: TextAlign.center,
    );
  }
}

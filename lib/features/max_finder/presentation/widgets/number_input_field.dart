import 'package:flutter/material.dart';
import 'package:maxfinderapp/core/theme/text_styles.dart'; // Import AppTextStyles

class NumberInputField extends StatelessWidget {
  final String label;
  final String hintText;
  final void Function(String) onChanged;

  const NumberInputField({
    super.key,
    required this.label,
    required this.hintText,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChanged,
      keyboardType: TextInputType.number, // Changed to TextInputType.number
      decoration: InputDecoration(
        labelText: label,
        hintText: hintText,
        labelStyle: AppTextStyles.inputLabel, // Applied inputLabel style
        border: const OutlineInputBorder(),
      ),
    );
  }
}

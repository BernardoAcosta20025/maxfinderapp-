import 'package:flutter/material.dart';

class EvaluateButton extends StatelessWidget {
  final VoidCallback onPressed;

  const EvaluateButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: const Text('Evaluar'),
    );
  }
}


import 'package:flutter/material.dart';
import 'dart:math';

class MaxFinderProvider extends ChangeNotifier {
  String number1 = '';
  String number2 = '';
  String number3 = '';
  String result = '';
  String? error;

  void onNumber1Changed(String value) {
    number1 = value;
    result = '';
    error = null;
    notifyListeners();
  }

  void onNumber2Changed(String value) {
    number2 = value;
    result = '';
    error = null;
    notifyListeners();
  }

  void onNumber3Changed(String value) {
    number3 = value;
    result = '';
    error = null;
    notifyListeners();
  }

  void evaluateNumbers() {
    final num1 = int.tryParse(number1);
    final num2 = int.tryParse(number2);
    final num3 = int.tryParse(number3);

    if (num1 == null || num2 == null || num3 == null) {
      error = 'Por favor, ingrese números válidos.';
      result = '';
    } else {
      final maxValue = max(num1, max(num2, num3));
      result = 'El número más grande es: $maxValue';
      error = null;
    }
    notifyListeners();
  }
}

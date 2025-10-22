import 'dart:math';
import 'package:maxfinderapp/domain/entities/number_input.dart';

class FindMaxNumberUseCase {
  String execute(NumberInput numbers) {
    final List<double> list = [];
    if (numbers.number1 != null) {
      list.add(numbers.number1!);
    }
    if (numbers.number2 != null) {
      list.add(numbers.number2!);
    }
    if (numbers.number3 != null) {
      list.add(numbers.number3!);
    }

    if (list.isEmpty) {
      return 'No se han ingresado números.';
    }

    final maxNumber = list.reduce(max);
    return 'El número mayor es: $maxNumber';
  }
}
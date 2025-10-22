import 'dart:math';
import 'package:maxfinderapp/features/max_finder/domain/entities/number_input.dart';

class FindMaxNumberUseCase {
  int execute(NumberInput params) {
    if (params.number1 == null || params.number2 == null || params.number3 == null) {
      throw Exception('Invalid input: all numbers must be provided.');
    }
    return max(params.number1!, max(params.number2!, params.number3!));
  }
}

import 'package:maxfinderapp/features/max_finder/domain/entities/max_of_three.dart';
import 'package:maxfinderapp/features/max_finder/domain/entities/number_input.dart';
import 'package:maxfinderapp/features/max_finder/domain/repositories/max_finder_repository.dart';

class GetMaxOfThree {
  final MaxFinderRepository repository;

  GetMaxOfThree(this.repository);

  Future<MaxOfThree> execute(NumberInput params) async {
    if (params.number1 == null || params.number2 == null || params.number3 == null) {
      throw Exception('Invalid input: all numbers must be provided.');
    }
    final result = await repository.findMax(params);
    return MaxOfThree(value: result);
  }
}

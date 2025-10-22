import 'package:maxfinderapp/features/max_finder/domain/entities/number_input.dart';

abstract class MaxFinderRepository {
  Future<int> findMax(NumberInput input);
}

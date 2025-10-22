import 'package:maxfinderapp/features/max_finder/domain/entities/max_of_three.dart';

abstract class MaxFinderLocalDataSource {
  Future<MaxOfThree> findMax(int a, int b, int c);
}


import 'dart:math';

import 'package:maxfinderapp/features/max_finder/data/datasources/max_finder_local_data_source.dart';
import 'package:maxfinderapp/features/max_finder/domain/entities/max_of_three.dart';

class MaxFinderLocalDataSourceImpl implements MaxFinderLocalDataSource {
  @override
  Future<MaxOfThree> findMax(int a, int b, int c) async {
    // Simulate a delay to mimic a real data source
    await Future.delayed(const Duration(seconds: 1));
    final maxValue = max(a, max(b, c));
    return MaxOfThree(value: maxValue);
  }
}

import 'package:maxfinderapp/features/max_finder/data/datasources/max_finder_local_data_source.dart';
import 'package:maxfinderapp/features/max_finder/domain/entities/number_input.dart';
import 'package:maxfinderapp/features/max_finder/domain/repositories/max_finder_repository.dart';

class MaxOfThreeRepositoryImpl implements MaxFinderRepository {
  final MaxFinderLocalDataSource localDataSource;

  MaxOfThreeRepositoryImpl({required this.localDataSource});

  @override
  Future<int> findMax(NumberInput input) async {
    final resultEntity = await localDataSource.findMax(input.number1!, input.number2!, input.number3!);
    return resultEntity.value;
  }
}

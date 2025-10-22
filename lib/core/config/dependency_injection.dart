import 'package:get_it/get_it.dart';
import 'package:maxfinderapp/features/max_finder/domain/usecases/find_max_number_usecase.dart';
import 'package:maxfinderapp/features/max_finder/presentation/cubit/max_finder_cubit.dart'; // Changed import

final sl = GetIt.instance; // sl is short for Service Locator

Future<void> init() async {
  // Features - Max Finder
  // Cubit
  sl.registerFactory(() => MaxFinderCubit(findMaxNumberUseCase: sl()));

  // Use cases
  sl.registerLazySingleton(() => FindMaxNumberUseCase());
}

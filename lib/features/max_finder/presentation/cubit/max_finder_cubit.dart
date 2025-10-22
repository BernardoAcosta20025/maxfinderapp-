import 'package:bloc/bloc.dart';
import 'package:maxfinderapp/features/max_finder/domain/entities/number_input.dart';
import 'package:maxfinderapp/features/max_finder/domain/usecases/find_max_number_usecase.dart';
import 'package:maxfinderapp/features/max_finder/presentation/cubit/max_finder_state.dart';

class MaxFinderCubit extends Cubit<MaxFinderState> {
  final FindMaxNumberUseCase findMaxNumberUseCase;

  MaxFinderCubit({required this.findMaxNumberUseCase}) : super(const MaxFinderState());

  void updateNumberA(String value) {
    emit(state.copyWith(numberA: value, result: '', errorMessage: null));
  }

  void updateNumberB(String value) {
    emit(state.copyWith(numberB: value, result: '', errorMessage: null));
  }

  void updateNumberC(String value) {
    emit(state.copyWith(numberC: value, result: '', errorMessage: null));
  }

  void evaluateNumbers() {
    try {
      final numA = int.tryParse(state.numberA);
      final numB = int.tryParse(state.numberB);
      final numC = int.tryParse(state.numberC);

      if (numA == null || numB == null || numC == null) {
        emit(state.copyWith(errorMessage: 'Por favor, ingrese números válidos.', result: ''));
        return;
      }

      final result = findMaxNumberUseCase.execute(NumberInput(number1: numA, number2: numB, number3: numC));
      emit(state.copyWith(result: 'El número más grande es: $result', errorMessage: null));
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString(), result: ''));
    }
  }
}

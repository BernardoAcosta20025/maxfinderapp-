import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maxfinderapp/domain/usecases/find_max_number.dart';
import 'package:maxfinderapp/domain/entities/number_input.dart';
import 'max_finder_state.dart';

class MaxFinderCubit extends Cubit<MaxFinderState> {
  final FindMaxNumberUseCase _findMaxNumberUseCase;

  MaxFinderCubit(this._findMaxNumberUseCase) : super(const MaxFinderState());

  void updateNumber1(String value) {
    emit(state.copyWith(number1: value, result: '', clearError: true));
  }

  void updateNumber2(String value) {
    emit(state.copyWith(number2: value, result: '', clearError: true));
  }

  void updateNumber3(String value) {
    emit(state.copyWith(number3: value, result: '', clearError: true));
  }

  void evaluateNumbers() {
    final double? num1 = double.tryParse(state.number1);
    final double? num2 = double.tryParse(state.number2);
    final double? num3 = double.tryParse(state.number3);

    if (state.number1.isNotEmpty && num1 == null ||
        state.number2.isNotEmpty && num2 == null ||
        state.number3.isNotEmpty && num3 == null) {
      emit(state.copyWith(error: 'Por favor, ingrese solo números válidos.'));
      return;
    }

    final input = NumberInput(number1: num1, number2: num2, number3: num3);
    final result = _findMaxNumberUseCase.execute(input);
    emit(state.copyWith(result: result));
  }
}

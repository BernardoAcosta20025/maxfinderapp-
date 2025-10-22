import 'package:equatable/equatable.dart';

class MaxFinderState extends Equatable {
  final String number1;
  final String number2;
  final String number3;
  final String result;
  final String? error;

  const MaxFinderState({
    this.number1 = '',
    this.number2 = '',
    this.number3 = '',
    this.result = '',
    this.error,
  });

  MaxFinderState copyWith({
    String? number1,
    String? number2,
    String? number3,
    String? result,
    String? error,
    bool clearError = false,
  }) {
    return MaxFinderState(
      number1: number1 ?? this.number1,
      number2: number2 ?? this.number2,
      number3: number3 ?? this.number3,
      result: result ?? this.result,
      error: clearError ? null : error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [number1, number2, number3, result, error];
}

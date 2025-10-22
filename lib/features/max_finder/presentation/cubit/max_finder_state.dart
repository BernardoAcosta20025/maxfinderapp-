import 'package:equatable/equatable.dart';

class MaxFinderState extends Equatable {
  final String numberA;
  final String numberB;
  final String numberC;
  final String result;
  final String? errorMessage;

  const MaxFinderState({
    this.numberA = '',
    this.numberB = '',
    this.numberC = '',
    this.result = '',
    this.errorMessage,
  });

  MaxFinderState copyWith({
    String? numberA,
    String? numberB,
    String? numberC,
    String? result,
    String? errorMessage,
  }) {
    return MaxFinderState(
      numberA: numberA ?? this.numberA,
      numberB: numberB ?? this.numberB,
      numberC: numberC ?? this.numberC,
      result: result ?? this.result,
      errorMessage: errorMessage, // Allow null to clear error
    );
  }

  @override
  List<Object?> get props => [numberA, numberB, numberC, result, errorMessage];
}

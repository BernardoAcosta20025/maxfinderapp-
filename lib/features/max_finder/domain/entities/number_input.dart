import 'package:equatable/equatable.dart';

class NumberInput extends Equatable {
  final int? number1;
  final int? number2;
  final int? number3;

  const NumberInput({
    this.number1,
    this.number2,
    this.number3,
  });

  @override
  List<Object?> get props => [number1, number2, number3];
}
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maxfinderapp/domain/usecases/find_max_number.dart';
import 'package:maxfinderapp/presentation/providers/bloc/max_finder_bloc.dart';
import 'package:mocktail/mocktail.dart';

class MockFindMaxNumber extends Mock implements FindMaxNumber {}

void main() {
  late MaxFinderBloc maxFinderBloc;
  late MockFindMaxNumber mockFindMaxNumber;

  setUp(() {
    mockFindMaxNumber = MockFindMaxNumber();
    maxFinderBloc = MaxFinderBloc(findMaxNumber: mockFindMaxNumber);
  });

  group('MaxFinderBloc', () {
    test('initial state is MaxFinderInitial', () {
      expect(maxFinderBloc.state, equals(MaxFinderInitial()));
    });

    blocTest<MaxFinderBloc, MaxFinderState>(
      'emits [MaxFinderLoading, MaxFinderLoaded] when FindMaxNumberEvent is added.',
      build: () {
        when(() => mockFindMaxNumber.execute(any())).thenReturn(10);
        return maxFinderBloc;
      },
      act: (bloc) => bloc.add(const FindMaxNumberEvent('1, 2, 10')),
      expect: () => [
        MaxFinderLoading(),
        const MaxFinderLoaded(10),
      ],
    );

    blocTest<MaxFinderBloc, MaxFinderState>(
      'emits [MaxFinderLoading, MaxFinderError] when FindMaxNumberEvent is added with invalid input.',
      build: () {
        when(() => mockFindMaxNumber.execute(any())).thenThrow(Exception());
        return maxFinderBloc;
      },
      act: (bloc) => bloc.add(const FindMaxNumberEvent('a, b, c')),
      expect: () => [
        MaxFinderLoading(),
        const MaxFinderError('Invalid input. Please enter a comma-separated list of numbers.'),
      ],
    );

    blocTest<MaxFinderBloc, MaxFinderState>(
      'emits [MaxFinderLoading, MaxFinderError] when FindMaxNumberEvent is added with empty input.',
      build: () {
        when(() => mockFindMaxNumber.execute(any())).thenThrow(Exception());
        return maxFinderBloc;
      },
      act: (bloc) => bloc.add(const FindMaxNumberEvent('')),
      expect: () => [
        MaxFinderLoading(),
        const MaxFinderError('Invalid input. Please enter a comma-separated list of numbers.'),
      ],
    );
  });
}

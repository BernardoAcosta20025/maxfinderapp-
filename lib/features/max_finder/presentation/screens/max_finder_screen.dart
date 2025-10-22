import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maxfinderapp/features/max_finder/presentation/cubit/max_finder_cubit.dart';
import 'package:maxfinderapp/features/max_finder/presentation/cubit/max_finder_state.dart';
import 'package:maxfinderapp/features/max_finder/presentation/widgets/evaluate_button.dart';
import 'package:maxfinderapp/features/max_finder/presentation/widgets/number_input_field.dart';
import 'package:maxfinderapp/features/max_finder/presentation/widgets/result_display.dart';
import 'package:maxfinderapp/core/config/dependency_injection.dart' as di;

class MaxFinderScreen extends StatelessWidget {
  const MaxFinderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<MaxFinderCubit>(),
      child: const _MaxFinderView(),
    );
  }
}

class _MaxFinderView extends StatelessWidget {
  const _MaxFinderView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MaxFinder'),
      ),
      body: BlocConsumer<MaxFinderCubit, MaxFinderState>(
        listener: (context, state) {
          if (state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  NumberInputField(
                    label: 'Número 1',
                    hintText: 'Ingrese el primer número',
                    onChanged: (value) =>
                        context.read<MaxFinderCubit>().updateNumberA(value),
                  ),
                  const SizedBox(height: 16),
                  NumberInputField(
                    label: 'Número 2',
                    hintText: 'Ingrese el segundo número',
                    onChanged: (value) =>
                        context.read<MaxFinderCubit>().updateNumberB(value),
                  ),
                  const SizedBox(height: 16),
                  NumberInputField(
                    label: 'Número 3',
                    hintText: 'Ingrese el tercer número',
                    onChanged: (value) =>
                        context.read<MaxFinderCubit>().updateNumberC(value),
                  ),
                  const SizedBox(height: 32),
                  EvaluateButton(
                    onPressed: () =>
                        context.read<MaxFinderCubit>().evaluateNumbers(),
                  ),
                  const SizedBox(height: 32),
                  if (state.result.isNotEmpty)
                    ResultDisplay(result: state.result),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
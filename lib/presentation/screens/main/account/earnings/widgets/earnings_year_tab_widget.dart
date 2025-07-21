import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class EarningsYearTabWidget extends StatelessWidget {
  const EarningsYearTabWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EarningsCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.earningsData,
      builder: (context, snapshot, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            EarningsGraphWidget(
              labels: List.generate(12, (i) => i.toMonthName()),
              totalAmount: '20000',
              data: snapshot,
            ),
          ],
        );
      },
    );
  }
}

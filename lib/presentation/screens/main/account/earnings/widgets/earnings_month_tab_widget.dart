import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class EarningsMonthTabWidget extends StatelessWidget {
  const EarningsMonthTabWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EarningsCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.earningsData,
      builder: (context, snapshot, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              color: Theme.of(context).primaryColor,
              child: Column(
                children: [
                  SizedBox(height: 30),
                  CurrencyBuilderWidget(
                    builder: (context, data) => Text(
                      '${data.symbol}20,000',
                      style: context.textStyles.textStyle30.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Text(
                    context.strings.totalEarning,
                    style: context.textStyles.textStyle12.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            EarningsGraphWidget(
              labels: List.generate(12, (i) => i.toMonthName()),
              data: snapshot,
            ),
            Container(color: Theme.of(context).primaryColor, height: 10),
          ],
        );
      },
    );
  }
}

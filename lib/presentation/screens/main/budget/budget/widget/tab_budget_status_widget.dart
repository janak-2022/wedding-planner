import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabBudgetStatusWidget extends StatelessWidget {
  const TabBudgetStatusWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      children: [
        CountHeaderWidget(
          isEdit: true,
          title: context.strings.totalBudget,
          items: [
            CountData(count: 1000, name: context.strings.paid),
            CountData(count: 1200, name: context.strings.planned),
            CountData(count: 500, name: context.strings.remaining),
          ],
        ),
        SizedBox(height: 16),
        BudgetStatusCollapsibleWidget(
          title: "${context.strings.remaining} (343€) ",
          content: _BudgetWidget(count: 3),
        ),
        SizedBox(height: 10),
        BudgetStatusCollapsibleWidget(
          title: "${context.strings.planned} (500€) ",
          content: _BudgetWidget(count: 3),
        ),
        SizedBox(height: 10),
        BudgetStatusCollapsibleWidget(
          title: "${context.strings.paid} (1.310€)",
          content: _BudgetWidget(count: 3),
        ),
      ],
    );
  }
}

class _BudgetWidget extends StatelessWidget {
  const _BudgetWidget({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: count,
      shrinkWrap: true,
      padding: EdgeInsets.only(left: 16, top: 10),
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (context, inex) {
        return Divider(height: 10, color: Colors.transparent);
      },
      itemBuilder: (context, index) {
        return _CheckInfoWidget();
      },
    );
  }
}

class _CheckInfoWidget extends StatelessWidget {
  const _CheckInfoWidget();

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Wedding Shower',
            style: context.textStyles.textStyle14.copyWith(
              fontWeight: FontWeight.w500,
              height: 1,
            ),
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Text(
                '18 Nov 23',
                style: context.textStyles.textStyle14.copyWith(
                  color: AppColors.cTextLight,
                  height: 1,
                ),
              ),
              SizedBox(width: 5),
              Spacer(),
              Text(
                '500/1.500€',
                style: context.textStyles.textStyle12.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabBudgetOtherWidget extends StatelessWidget {
  const TabBudgetOtherWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: NoDataFoundWidget(
        image: AppImages.imgNoBudgetData,
        title: context.strings.noBudgetTitle,
        description: context.strings.noBudgetDescription,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabChecklistOtherWidget extends StatelessWidget {
  const TabChecklistOtherWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: NoDataFoundWidget(
        image: AppIcons.icNoEventData,
        title: context.strings.noEventTitle,
        description: context.strings.noEventDescription,
      ),
    );
  }
}

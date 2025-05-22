import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabTableWidget extends StatelessWidget {
  const TabTableWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      children: [
        GuestCounterWidget(
          baseColor: AppColors.bluePrimary,
          items: [
            CountData(
              guestCount: 20,
              statusName: context.strings.allocatedFully,
            ),
            CountData(
              guestCount: 13,
              statusName: context.strings.partiallyFilled,
            ),
            CountData(guestCount: 0, statusName: context.strings.notAllocated),
          ],
        ),
        SizedBox(height: 16),
      ],
    );
  }
}


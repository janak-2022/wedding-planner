import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownTemplateWidget1 extends StatelessWidget {
  const CountdownTemplateWidget1({super.key, required this.item});

  final Countdown item;

  String getCountdownMessage(BuildContext context, DateTime targetDate) {
    final now = DateTime.now();
    final difference = targetDate.difference(now).inDays;
    final formattedDate = DateFormat('MM/dd').format(targetDate);

    if (difference <= 0) {
      return 'Today is the day! $formattedDate';
    } else if (difference == 1) {
      return 'Just $difference\nMore Day! $formattedDate';
    } else {
      return 'Just $difference\nMore Days! $formattedDate';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0),
                  Color(0xFF919982),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Text(
                item.title,
                style: context.textStyles.textStyle.copyWith(
                  fontSize: 40,
                  color: Colors.white,
                  fontFamily: AppFonts.kaufman,
                ),
              ),
              Text(
                getCountdownMessage(context, item.date ?? DateTime.now()),
                style: context.textStyles.textStyle.copyWith(
                  fontSize: 26,
                  color: Colors.white,
                  fontFamily: AppFonts.marian,
                ),
              ),
              SizedBox(height: 10),
              Container(
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.3),
                  ),
                ),
                child: CountdownTimerWidget(date: item.date ?? DateTime.now()),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

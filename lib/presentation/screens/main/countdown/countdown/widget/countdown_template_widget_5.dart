import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownTemplateWidget5 extends StatelessWidget {
  const CountdownTemplateWidget5({super.key, required this.item});

  final Countdown item;

  String getCountdownNumber(DateTime date) {
    final now = DateTime.now();
    final days = date.difference(now).inDays;

    return days > 0 ? days.toString() : '0';
  }

  String getCountdownUnit(DateTime date) {
    final now = DateTime.now();
    final days = date.difference(now).inDays;

    if (days <= 0) return 'days left';
    return days == 1 ? 'day left' : 'days left';
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: RadialGradient(
                center: Alignment.center,
                radius: 1.5,
                colors: [
                  AppColors.cTextDark.withValues(alpha: 0),
                  AppColors.cTextDark,
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                getCountdownNumber(item.date ?? DateTime.now()),
                style: context.textStyles.textStyle.copyWith(
                  fontSize: 80,
                  color: Colors.white,
                  fontFamily: AppFonts.lusitana,
                  height: 1,
                ),
              ),
              Text(
                getCountdownUnit(item.date ?? DateTime.now()),
                style: context.textStyles.textStyle.copyWith(
                  fontSize: 32,
                  color: Colors.white,
                  fontFamily: AppFonts.lusitana,
                  height: 1,
                ),
              ),
              const Spacer(),
              Text(
                item.title.toUpperCase(),
                style: context.textStyles.textStyle.copyWith(
                  fontSize: 38,
                  color: Colors.white,
                  fontFamily: AppFonts.lusitana,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

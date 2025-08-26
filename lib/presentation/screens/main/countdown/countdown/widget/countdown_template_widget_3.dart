import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownTemplateWidget3 extends StatelessWidget {
  const CountdownTemplateWidget3({super.key, required this.item});

  final Countdown item;

  String getCountdownNumber(DateTime date) {
    final now = DateTime.now();
    if (!date.isAfter(now)) return '0';

    final days = date.difference(now).inDays;

    if (days < 30) {
      return days.toString();
    } else if (days < 365) {
      return (days / 30).floor().toString();
    } else {
      return (days / 365).floor().toString();
    }
  }

  String getCountdownUnit(DateTime date) {
    final now = DateTime.now();
    if (!date.isAfter(now)) return 'more days!';

    final days = date.difference(now).inDays;

    if (days < 30) {
      return days == 1 ? 'more day!' : 'more days!';
    } else if (days < 365) {
      final months = (days / 30).floor();
      return months == 1 ? 'more month!' : 'more months!';
    } else {
      final years = (days / 365).floor();
      return years == 1 ? 'more year!' : 'more years!';
    }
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
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.cTextDark.withValues(alpha: 0.6),
                  AppColors.cTextDark.withValues(alpha: 0.4),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.all(20),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.cTextDark.withValues(alpha: 0.0),
                  AppColors.cTextDark.withValues(alpha: 0.1),
                  AppColors.cTextDark.withValues(alpha: 0.4),
                ],
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Just',
                  style: context.textStyles.textStyle.copyWith(
                    fontSize: 36,
                    color: Colors.white,
                    fontFamily: AppFonts.lusitana,
                    height: 0.8,
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  getCountdownNumber(item.date ?? DateTime.now()),
                  style: context.textStyles.textStyle.copyWith(
                    fontSize: 72,
                    color: Colors.white,
                    fontFamily: AppFonts.lusitana,
                    height: 0.9,
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  getCountdownUnit(item.date ?? DateTime.now()),
                  style: context.textStyles.textStyle.copyWith(
                    fontSize: 36,
                    color: Colors.white,
                    fontFamily: AppFonts.lusitana,
                    height: 1,
                  ),
                  textAlign: TextAlign.center,
                ),
                const Spacer(),
                Text(
                  item.title.toUpperCase(),
                  style: context.textStyles.textStyle.copyWith(
                    fontSize: 38,
                    color: Colors.white,
                    fontFamily: AppFonts.lusitana,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

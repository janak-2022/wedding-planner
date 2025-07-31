import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownTemplateWidget2 extends StatelessWidget {
  const CountdownTemplateWidget2({super.key, required this.item});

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
    if (!date.isAfter(now)) return 'DAYS UNTIL';

    final days = date.difference(now).inDays;

    if (days < 30) {
      return days == 1 ? 'DAY UNTIL' : 'DAYS UNTIL';
    } else if (days < 365) {
      final months = (days / 30).floor();
      return months == 1 ? 'MONTH UNTIL' : 'MONTHS UNTIL';
    } else {
      final years = (days / 365).floor();
      return years == 1 ? 'YEAR UNTIL' : 'YEARS UNTIL';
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
              color: AppColors.cTextDark.withValues(alpha: 0.4),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    getCountdownNumber(item.date ?? DateTime.now()),
                    style: context.textStyles.textStyle.copyWith(
                      fontSize: 84,
                      color: Colors.white,
                      fontFamily: AppFonts.magnoliaScript,
                    ),
                  ),
                  SizedBox(
                    height: 90,
                    child: VerticalDivider(
                      color: Colors.white,
                      thickness: 3,
                      width: 30,
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        getCountdownUnit(item.date ?? DateTime.now()),
                        style: context.textStyles.textStyle.copyWith(
                          fontSize: 26,
                          color: Colors.white,
                          fontFamily: AppFonts.timesNewRoman,
                          height: 1.2,
                        ),
                      ),
                      Text(
                        '"I DO"',
                        style: context.textStyles.textStyle.copyWith(
                          fontSize: 52,
                          color: Colors.white,
                          fontFamily: AppFonts.timesNewRoman,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Divider(
                color: Colors.white,
                thickness: 3,
                height: 20,
                indent: 30,
                endIndent: 30,
              ),
              Text(
                item.title.toUpperCase(),
                style: context.textStyles.textStyle.copyWith(
                  fontSize: 42,
                  color: Colors.white,
                  fontFamily: AppFonts.viLucBinhHoa,
                ),
              ),
              Text(
                item.date?.todMMMMYyyy().toUpperCase() ?? '',
                style: context.textStyles.textStyle.copyWith(
                  fontSize: 16,
                  color: Colors.white,
                  fontFamily: AppFonts.poppins,
                  letterSpacing: 4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

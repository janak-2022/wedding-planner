import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownTemplateWidget2 extends StatelessWidget {
  const CountdownTemplateWidget2({super.key, required this.item});

  final Countdown item;

  String getCountdownNumber(DateTime targetDate) {
    final now = DateTime.now();
    if (!targetDate.isAfter(now)) return '0';

    final days = targetDate.difference(now).inDays;

    if (days < 30) {
      return days.toString();
    } else if (days < 365) {
      return (days / 30).floor().toString();
    } else {
      return (days / 365).floor().toString();
    }
  }

  String getCountdownUnit(DateTime targetDate) {
    final now = DateTime.now();
    if (!targetDate.isAfter(now)) return 'DAYS UNTIL';

    final days = targetDate.difference(now).inDays;

    if (days < 30) {
      return 'DAYS UNTIL';
    } else if (days < 365) {
      return 'MONTHS UNTIL';
    } else {
      return 'YEARS UNTIL';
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
                  Colors.black26,
                  Colors.black26,
                ],
              ),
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
                          fontSize: 40,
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
                  fontSize: 36,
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

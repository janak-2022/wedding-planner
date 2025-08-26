import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownTemplateWidget5 extends StatelessWidget {
  const CountdownTemplateWidget5({super.key, required this.item});

  final Countdown item;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(40),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.bgTemplatePattern5),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        children: [
          Text(
            (item.date ?? DateTime.now()).getRemainingDays().toString(),
            style: context.textStyles.textStyle.copyWith(
              fontSize: 96,
              color: Colors.white,
              fontFamily: AppFonts.kameron,
              height: 1,
            ),
          ),
          Text(
            'days left',
            style: context.textStyles.textStyle.copyWith(
              fontSize: 40,
              color: Colors.white,
              fontFamily: AppFonts.kameron,
              height: 1,
            ),
          ),
          const Spacer(),
          Text(
            item.title,
            style: context.textStyles.textStyle.copyWith(
              fontSize: 32,
              color: Colors.white,
              fontFamily: AppFonts.kameron,
            ),
          ),
        ],
      ),
    );
  }
}

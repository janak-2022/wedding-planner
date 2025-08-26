import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownTemplateWidget2 extends StatelessWidget {
  const CountdownTemplateWidget2({super.key, required this.item});

  final Countdown item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(30),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.bgTemplatePattern2),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            item.title,
            style: context.textStyles.textStyle.copyWith(
              fontSize: 26,
              color: Colors.white,
              fontFamily: AppFonts.kavivanar,
            ),
          ),
          Container(
            width: 30,
            height: 6,
            margin: EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          Text(
            'JUST ${item.safeDate.getRemainingDays()}'.toUpperCase(),
            style: context.textStyles.textStyle.copyWith(
              fontSize: 30,
              color: Colors.white,
              fontFamily: AppFonts.libreCaslonDisplay,
              letterSpacing: 4,
            ),
          ),
          Row(
            children: [
              Text(
                'More Days!'.toUpperCase(),
                style: context.textStyles.textStyle.copyWith(
                  fontSize: 30,
                  color: Colors.white,
                  fontFamily: AppFonts.libreCaslonDisplay,
                  letterSpacing: 4,
                ),
              ),
              SizedBox(width: 10),
              Text(
                item.safeDate.todMM().toUpperCase(),
                style: context.textStyles.textStyle.copyWith(
                  fontSize: 18,
                  color: Colors.white,
                  fontFamily: AppFonts.libreCaslonDisplay,
                  letterSpacing: 4,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

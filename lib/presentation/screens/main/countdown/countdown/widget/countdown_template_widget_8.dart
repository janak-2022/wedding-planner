import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownTemplateWidget8 extends StatelessWidget {
  const CountdownTemplateWidget8({super.key, required this.item});

  final Countdown item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(40, 12, 40, 26),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.bgTemplatePattern3),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'SAVE THE DATE',
            style: context.textStyles.textStyle.copyWith(
              fontSize: 28,
              color: Colors.white,
              fontFamily: AppFonts.jaro,
              height: 1,
            ),
          ),
          Spacer(),
          Text(
            item.title,
            style: context.textStyles.textStyle.copyWith(
              fontSize: 40,
              color: Colors.white,
              fontFamily: AppFonts.italianno,
            ),
            textAlign: TextAlign.center,
          ),
          Text(
            item.safeDate.todMMMMYyyy(),
            style: context.textStyles.textStyle.copyWith(
              fontSize: 16,
              color: Colors.white,
              fontFamily: AppFonts.istokWeb,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10),
          Text(
            'Join us as we begin our new life together 🌸',
            style: context.textStyles.textStyle.copyWith(
              fontSize: 12,
              color: Colors.white,
              fontFamily: AppFonts.oleoScriptSwashCaps,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

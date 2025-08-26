import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownTemplateWidget4 extends StatelessWidget {
  const CountdownTemplateWidget4({super.key, required this.item});

  final Countdown item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            'SAVE THE DATE'.toUpperCase(),
            style: context.textStyles.textStyle.copyWith(
              fontSize: 32,
              color: Colors.white,
              fontFamily: AppFonts.oldStandardTT,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 16),
          Wrap(
            spacing: 10,
            children: List.generate(
              9,
              (i) => Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(6)),
                ),
              ),
            ),
          ),
          SizedBox(height: 16),
          Text(
            'Thank you for joining us as we begin our new life together',
            style: context.textStyles.textStyle.copyWith(
              fontSize: 18,
              color: Colors.white,
              fontFamily: AppFonts.oldStandardTT,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 30),
          Container(
            padding: EdgeInsets.symmetric(vertical: 4, horizontal: 16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: Text(
              'Zoya & Saad',
              style: context.textStyles.textStyle.copyWith(
                fontSize: 32,
                color: Colors.white,
                fontFamily: AppFonts.oldStandardTT,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

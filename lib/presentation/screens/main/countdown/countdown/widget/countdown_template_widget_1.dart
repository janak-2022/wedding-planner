import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownTemplateWidget1 extends StatelessWidget {
  const CountdownTemplateWidget1({super.key, required this.item});

  final Countdown item;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(30),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.bgTemplatePattern1),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                (item.date ?? DateTime.now()).getRemainingDays().toString(),
                style: context.textStyles.textStyle.copyWith(
                  fontSize: 56,
                  color: Colors.white,
                  fontFamily: AppFonts.originalSurfer,
                ),
              ),
              SizedBox(
                height: 40,
                child: VerticalDivider(thickness: 3, width: 32),
              ),
              Column(
                children: [
                  Text(
                    'DAYS UNTIL',
                    style: context.textStyles.textStyle.copyWith(
                      fontSize: 16,
                      color: Colors.white,
                      fontFamily: AppFonts.libreCaslonDisplay,
                    ),
                  ),
                  Text(
                    '“I  DO”',
                    style: context.textStyles.textStyle.copyWith(
                      fontSize: 24,
                      color: Colors.white,
                      fontFamily: AppFonts.lusitana,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Divider(
            thickness: 2,
            height: 32,
            indent: 40,
            endIndent: 40,
          ),
          Text(
            item.title.toUpperCase(),
            style: context.textStyles.textStyle.copyWith(
              fontSize: 32,
              color: Colors.white,
              fontFamily: AppFonts.kantumruyPro,
            ),
          ),
          Text(
            (item.date ?? DateTime.now()).todMMMMYyyy(),
            style: context.textStyles.textStyle.copyWith(
              fontSize: 16,
              color: Colors.white,
              fontFamily: AppFonts.oldStandardTT,
            ),
          ),
        ],
      ),
    );
  }
}

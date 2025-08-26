import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownTemplateWidget7 extends StatelessWidget {
  const CountdownTemplateWidget7({super.key, required this.item});

  final Countdown item;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            margin: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImages.bgTemplatePattern1),
                fit: BoxFit.fill,
              ),
            ),
          ),
        ),

        Positioned(
          top: 46,
          right: 46,
          child: Text(
            item.safeDate.todMMMMYyyy().replaceAll(' ', '\n'),
            style: context.textStyles.textStyle.copyWith(
              fontSize: 16,
              color: Colors.white,
              fontFamily: AppFonts.oleoScript,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'JUST ${item.safeDate.getRemainingDays()} DAYS TO GO',
                style: context.textStyles.textStyle.copyWith(
                  fontSize: 28,
                  color: Colors.white,
                  fontFamily: AppFonts.oleoScript,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                item.title,
                style: context.textStyles.textStyle.copyWith(
                  fontSize: 28,
                  color: Colors.white,
                  fontFamily: AppFonts.oleoScript,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'Love is almost here ❤️',
                style: context.textStyles.textStyle.copyWith(
                  fontSize: 16,
                  color: Colors.white,
                  fontFamily: AppFonts.oleoScript,
                ),
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ],
    );
  }
}

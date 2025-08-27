import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownTemplateWidget3 extends StatelessWidget {
  const CountdownTemplateWidget3({super.key, required this.item});

  final Countdown item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(40, 40, 40, 16),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(item.layout.frame),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Just',
            style: context.textStyles.textStyle.copyWith(
              fontSize: 28,
              color: Colors.white,
              fontFamily: AppFonts.gerogia,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            item.safeDate.getRemainingDays().toString(),
            style: GoogleFonts.inriaSerif(
              fontSize: 80,
              color: Colors.white,
              fontWeight: FontWeight.w700,
              height: 0.8,
            ),
          ),
          Text(
            'more days!',
            style: GoogleFonts.kameron(fontSize: 32, color: Colors.white),
            textAlign: TextAlign.center,
          ),
          Spacer(),
          Text(
            item.title,
            style: GoogleFonts.kameron(fontSize: 32, color: Colors.white),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10),
          Text(
            '🤍',
            style: context.textStyles.textStyle.copyWith(
              fontSize: 26,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

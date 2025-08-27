import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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
          image: AssetImage(item.layout.frame),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        children: [
          Text(
            item.safeDate.getRemainingDays().toString(),
            style: GoogleFonts.kameron(
              fontSize: 96,
              color: Colors.white,
              height: 1,
            ),
          ),
          Text(
            'days left',
            style: GoogleFonts.kameron(
              fontSize: 40,
              color: Colors.white,
              height: 1,
            ),
          ),
          const Spacer(),
          Text(
            item.title,
            style: GoogleFonts.kameron(fontSize: 32, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

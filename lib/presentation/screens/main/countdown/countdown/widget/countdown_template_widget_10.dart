import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownTemplateWidget10 extends StatelessWidget {
  const CountdownTemplateWidget10({super.key, required this.item});

  final Countdown item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(40, 12, 40, 26),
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
            'SAVE THE DATE',
            style: GoogleFonts.jaro(
              fontSize: 28,
              color: Colors.white,
              height: 1,
            ),
          ),
          Spacer(),
          Text(
            item.title,
            style: GoogleFonts.italianno(fontSize: 40, color: Colors.white),
            textAlign: TextAlign.center,
          ),
          Text(
            item.safeDate.todMMMMYyyy(),
            style: GoogleFonts.istokWeb(fontSize: 16, color: Colors.white),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10),
          Text(
            'Join us as we begin our new life together 🌸',
            style: GoogleFonts.oleoScriptSwashCaps(
              fontSize: 12,
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

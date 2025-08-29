import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownTemplateWidget9 extends StatelessWidget {
  const CountdownTemplateWidget9({super.key, required this.item});

  final Countdown item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 40, horizontal: 20),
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
            'Just ${item.days} More Days!',
            style: GoogleFonts.oleoScriptSwashCaps(
              fontSize: 32,
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          Spacer(),
          Text(
            item.title,
            style: GoogleFonts.oleoScriptSwashCaps(
              fontSize: 40,
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          Text(
            item.safeDate.todMMMMYyyy(),
            style: GoogleFonts.itim(fontSize: 20, color: Colors.white),
            textAlign: TextAlign.center,
          ),
          Text(
            '${item.weeks} ${item.weeks == 1 ? "week" : "weeks"} until forever ♥',
            style: GoogleFonts.itim(
              fontSize: 24,
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

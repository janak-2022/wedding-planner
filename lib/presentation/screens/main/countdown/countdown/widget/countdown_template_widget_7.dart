import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownTemplateWidget7 extends StatelessWidget {
  const CountdownTemplateWidget7({super.key, required this.item});

  final Countdown item;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(item.layout.frame),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.all(46),
              child: Text(
                item.safeDate.todMMMMYyyy().replaceAll(' ', '\n'),
                style: GoogleFonts.oleoScript(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          Spacer(),
          Text(
            'JUST ${item.safeDate.getRemainingDays()} DAYS TO GO',
            style: GoogleFonts.oleoScript(
              fontSize: 28,
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            item.title,
            style: GoogleFonts.oleoScript(
              fontSize: 28,
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            'Love is almost here ❤️',
            style: GoogleFonts.oleoScript(fontSize: 16, color: Colors.white),
          ),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}

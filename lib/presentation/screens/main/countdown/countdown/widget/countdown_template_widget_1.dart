import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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
          image: AssetImage(item.layout.frame),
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
                item.safeDate.getRemainingDays().toString(),
                style: GoogleFonts.originalSurfer(
                  fontSize: 56,
                  color: Colors.white,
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
                    style: GoogleFonts.libreCaslonDisplay(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    '“I  DO”',
                    style: GoogleFonts.lusitana(
                      fontSize: 24,
                      color: Colors.white,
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
            style: GoogleFonts.kantumruyPro(fontSize: 32, color: Colors.white),
          ),
          Text(
            item.safeDate.todMMMMYyyy(),
            style: GoogleFonts.oldStandardTt(fontSize: 16, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownTemplateWidget11 extends StatelessWidget {
  const CountdownTemplateWidget11({super.key, required this.item});

  final Countdown item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 30, horizontal: 30),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(item.layout.frame),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Spacer(),
          _VerticalText('${item.days} DAYS LEFT'),
          Spacer(),
          Text(
            item.title,
            style: GoogleFonts.italianno(fontSize: 40, color: Colors.white),
          ),
          Text(
            item.safeDate.todMMMYy(),
            style: GoogleFonts.italianno(fontSize: 26, color: Colors.white),
          ),
          Text(
            'We’re almost there — love is near 💫',
            style: GoogleFonts.italianno(fontSize: 26, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class _VerticalText extends StatelessWidget {
  final String text;

  const _VerticalText(this.text);

  List<String> _tokenize(String input) {
    final regex = RegExp(r'(\d+|.)');
    return regex.allMatches(input).map((m) => m.group(0)!).toList();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = _tokenize(text.replaceAll(' ', ''));

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: tokens
          .map(
            (token) => Text(
              token,
              style: GoogleFonts.istokWeb(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          )
          .toList(),
    );
  }
}

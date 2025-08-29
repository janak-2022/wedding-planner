import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:markdown/markdown.dart';
import 'package:perfect_wedding_planner/index.dart';

class MarkupPreviewWidget extends StatelessWidget {
  const MarkupPreviewWidget({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Html(
              data: markdownToHtml(controller.text),
              onLinkTap: Utils().onLinkTap,
              /*style: {
                "h1": Style(fontFamily: AppFonts.nunito),
                "h2": Style(fontFamily: AppFonts.nunito),
                "h3": Style(fontFamily: AppFonts.nunito),
                "h4": Style(fontFamily: AppFonts.nunito),
                "h5": Style(fontFamily: AppFonts.nunito),
                "h6": Style(fontFamily: AppFonts.nunito),
                "p": Style(fontFamily: AppFonts.nunito),
                "u": Style(fontFamily: AppFonts.nunito),
                "strong": Style(fontFamily: AppFonts.nunito),
                "em": Style(fontFamily: AppFonts.nunito),
                "ul": Style(fontFamily: AppFonts.nunito),
                "li": Style(fontFamily: AppFonts.nunito),
              },*/
            ),
          ),
        ),
      ],
    );
  }
}

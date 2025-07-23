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
              style: {
                "h1": Style(fontFamily: 'Nunito'),
                "h2": Style(fontFamily: 'Nunito'),
                "h3": Style(fontFamily: 'Nunito'),
                "h4": Style(fontFamily: 'Nunito'),
                "h5": Style(fontFamily: 'Nunito'),
                "h6": Style(fontFamily: 'Nunito'),
                "p": Style(fontFamily: 'Nunito'),
                "u": Style(fontFamily: 'Nunito'),
                "strong": Style(fontFamily: 'Nunito'),
                "em": Style(fontFamily: 'Nunito'),
                "ul": Style(fontFamily: 'Nunito'),
                "li": Style(fontFamily: 'Nunito'),
              },
            ),
          ),
        ),
      ],
    );
  }
}

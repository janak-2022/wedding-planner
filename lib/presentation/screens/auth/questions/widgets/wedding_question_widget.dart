import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class WeddingQuestionWidget extends StatelessWidget {
  final String? image;
  final String title;
  final String description;
  final Widget child;

  const WeddingQuestionWidget({
    this.image,
    required this.title,
    required this.description,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...(image?.isNotEmpty ?? false)
              ? [
                  Center(child: SvgPicture.asset(image ?? "")),
                  SizedBox(height: 20),
                ]
              : [],
          Text(
            title,
            style: context.textStyles.textStyle28.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 10),
          Text(description, style: context.textStyles.textStyle14),
          SizedBox(height: 20),
          child,
          SizedBox(height: 16),
        ],
      ),
    );
  }
}

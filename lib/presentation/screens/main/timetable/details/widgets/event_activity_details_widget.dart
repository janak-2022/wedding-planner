import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class EventActivityDetailsWidget extends StatelessWidget {
  const EventActivityDetailsWidget({
    super.key,
    required this.title,
    required this.date,
    required this.description,
    this.initiallyExpanded = false,
  });

  final String title;
  final String date;
  final String description;
  final bool initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    return LabelSectionWidget(
      title: (value) => title,
      foreground: AppColors.cTextDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ContainerWidget(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            borderRadius: BorderRadius.circular(20),
            background: Theme.of(context).primaryColor.withValues(alpha: 0.2),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(AppIcons.icCalenderFilled),
                const SizedBox(width: 6),
                Text(
                  date,
                  style: context.textStyles.textStyle12.copyWith(color: AppColors.cTextLight),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          ContainerWidget(
            background: AppColors.cTabBackground,
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: ExpandableDescription(description: description),
          ),
        ],
      ),
    );
  }
}

class ExpandableDescription extends StatelessWidget {
  const ExpandableDescription({
    super.key,
    required this.description,
  });

  final String description;
  static const _trimLength = 100;

  @override
  Widget build(BuildContext context) {
    final readMore = ValueNotifier(false);

    return ValueListenableBuilder<bool>(
      valueListenable: readMore,
      builder: (context, isExpanded, _) {
        final fullText = description;
        final needsTruncation = fullText.length > _trimLength;

        final displayText = !needsTruncation || isExpanded
            ? fullText
            : fullText.substring(0, _trimLength) + '...';

        return RichText(
          text: TextSpan(
            style: context.textStyles.textStyle12.copyWith(color: AppColors.cTextLight),
            children: [
              TextSpan(text: displayText),
              if (needsTruncation)
                TextSpan(
                  text: isExpanded ? context.strings.readLess : context.strings.readMore,
                  style: context.textStyles.textStyle12.copyWith(
                    color: AppColors.bluePrimary,
                    fontWeight: FontWeight.w500,
                  ),
                  recognizer: TapGestureRecognizer()..onTap = () => readMore.value = !isExpanded,
                ),
            ],
          ),
        );
      },
    );
  }
}

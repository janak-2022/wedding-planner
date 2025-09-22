import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class EventActivityDetailsWidget extends StatelessWidget {
  const EventActivityDetailsWidget({
    super.key,
    required this.index,
    required this.length,
    required this.name,
    required this.date,
    required this.note,
  });

  final int index;
  final int length;
  final String name;
  final String date;
  final String note;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        children: [
          Stack(
            alignment: Alignment.topCenter,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: index == 0 ? 10 : 0,
                  right: 10,
                  bottom: index == length - 1 ? 16 : 0,
                ),
                child: CustomPaint(
                  size: const Size(2, double.infinity),
                  painter: DashedLinePainter(color: AppColors.cOrangeColor),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8, right: 10),
                child: ContainerWidget(
                  padding: EdgeInsets.symmetric(vertical: 3, horizontal: 3),
                  background: AppColors.cOrangeColor,
                  child: SvgPicture.asset(
                    AppIcons.icTimerInput,
                    width: 14,
                    height: 14,
                    colorFilter: ColorFilter.mode(
                      Colors.white,
                      BlendMode.srcATop,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: LabelSectionWidget(
                title: (value) => name,
                foreground: AppColors.cTextDark,
                expanded: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ContainerWidget(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      background: Theme.of(
                        context,
                      ).primaryColor.withValues(alpha: 0.2),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(AppIcons.icCalenderFilled),
                          const SizedBox(width: 6),
                          Text(
                            date,
                            style: context.textStyles.textStyle12.copyWith(
                              color: AppColors.cTextLight,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    note.isNotEmpty
                        ? ContainerWidget(
                            background: AppColors.cTabBackground,
                            padding: EdgeInsets.symmetric(
                              vertical: 8,
                              horizontal: 16,
                            ),
                            child: ExpandableDescription(description: note),
                          )
                        : SizedBox.shrink(),
                  ],
                ),
              ),
            ),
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
            style: context.textStyles.textStyle12.copyWith(
              color: AppColors.cTextLight,
            ),
            children: [
              TextSpan(text: displayText),
              if (needsTruncation)
                TextSpan(
                  text: isExpanded
                      ? context.strings.readLess
                      : context.strings.readMore,
                  style: context.textStyles.textStyle12.copyWith(
                    color: AppColors.bluePrimary,
                    fontWeight: FontWeight.w500,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () => readMore.value = !isExpanded,
                ),
            ],
          ),
        );
      },
    );
  }
}

class DashedLinePainter extends CustomPainter {
  final Color color;
  final double dashLength;
  final double gapLength;

  const DashedLinePainter({
    required this.color,
    this.dashLength = 3,
    this.gapLength = 3,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = size.width
      ..strokeCap = StrokeCap.butt;

    double y = 0;
    while (y < size.height) {
      final nextY = (y + dashLength).clamp(0.0, size.height);
      canvas.drawLine(
        Offset(size.width / 2, y),
        Offset(size.width / 2, nextY),
        paint,
      );
      y = nextY + gapLength;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

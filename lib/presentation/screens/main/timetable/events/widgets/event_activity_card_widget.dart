import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class EventActivityCardWidget extends StatefulWidget {
  const EventActivityCardWidget({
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
  State<EventActivityCardWidget> createState() =>
      _EventActivityCardWidgetState();
}

class _EventActivityCardWidgetState extends State<EventActivityCardWidget> {
  bool _isReadMore = false;
  late ValueNotifier<bool> _isExpanded;

  @override
  void initState() {
    super.initState();
    _isExpanded = ValueNotifier<bool>(widget.initiallyExpanded);
  }

  @override
  void dispose() {
    _isExpanded.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _isExpanded,
      builder: (context, snapshot, _) {
        return InkWell(
          onTap: () => _isExpanded.value = !snapshot,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: SvgPicture.asset(AppIcons.icEventTimer),
                  ),
                  snapshot ? _SimpleDashedVerticalDivider() : SizedBox.shrink(),
                ],
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            widget.title,
                            style: context.textStyles.textStyle12.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Transform.rotate(
                          angle: snapshot ? math.pi / 2 : -math.pi / 2,
                          child: Icon(
                            Icons.arrow_back_ios_new_rounded,
                            size: 16,
                            color: AppColors.cInputIcon,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 100),
                      curve: Curves.easeInOut,
                      alignment: Alignment.topCenter,
                      child: snapshot
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Theme.of(
                                      context,
                                    ).primaryColor.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SvgPicture.asset(
                                        AppIcons.icCalenderFilled,
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        widget.date,
                                        style: context.textStyles.textStyle12
                                            .copyWith(
                                              color: AppColors.cTextLight,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(
                                        text:
                                            _isReadMore ||
                                                !(widget.description.length >
                                                    100)
                                            ? widget.description
                                            : '${widget.description.substring(0, widget.description.length > 100 ? 100 : widget.description.length)}...',
                                        style: context.textStyles.textStyle12
                                            .copyWith(
                                              color: AppColors.cTextLight,
                                              height: 1.4,
                                            ),
                                      ),
                                      if (widget.description.length > 100)
                                        TextSpan(
                                          text: _isReadMore
                                              ? context.strings.readLess
                                              : context.strings.readMore,
                                          style: context.textStyles.textStyle12
                                              .copyWith(
                                                color: AppColors.bluePrimary,
                                                fontWeight: FontWeight.w500,
                                              ),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () {
                                              setState(() {
                                                _isReadMore = !_isReadMore;
                                              });
                                            },
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SimpleDashedVerticalDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      width: 5, // Set the width for the line thickness
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween, // Distribute space
        children: List.generate(
          (150 / (5 + 3)).floor(), // Calculate number of dashes
          (index) => Container(
            height: 5,
            width: 1,
            color: AppColors.cOrangeColor,
          ),
        ),
      ),
    );
  }
}

class EventActivityData {
  final String id;
  final String title;
  final String description;
  final String date;

  const EventActivityData({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
  });
}

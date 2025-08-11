import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class CollapsibleSectionWidget extends StatefulWidget {
  const CollapsibleSectionWidget({
    super.key,
    required this.title,
    this.count = '',
    required this.content,
    this.icon,
    this.initiallyExpanded = false,
    this.selectionWidget = const SizedBox.shrink(),
  });

  final Widget? icon;
  final String title;
  final String count;
  final Widget content;
  final bool initiallyExpanded;
  final Widget selectionWidget;

  @override
  State<CollapsibleSectionWidget> createState() =>
      _CollapsibleSectionWidgetState();
}

class _CollapsibleSectionWidgetState extends State<CollapsibleSectionWidget> {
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
    return ValueListenableBuilder<bool>(
      valueListenable: _isExpanded,
      builder: (context, snapshot, _) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            InkWell(
              onTap: () => _isExpanded.value = !snapshot,
              splashColor: Colors.transparent,
              borderRadius: BorderRadius.circular(14),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.cTabBackground,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    widget.selectionWidget,
                    widget.icon != null ? widget.icon! : SizedBox.shrink(),
                    Expanded(
                      child: widget.count.isNotEmpty
                          ? Text(
                              '${widget.title} (${widget.count})',
                              style: context.textStyles.textStyle16.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            )
                          : Text(
                              widget.title,
                              style: context.textStyles.textStyle16.copyWith(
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
              ),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 100),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: snapshot ? widget.content : const SizedBox.shrink(),
            ),
          ],
        );
      },
    );
  }
}

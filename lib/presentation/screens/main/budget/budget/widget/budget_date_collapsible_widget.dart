import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class BudgetDateCollapsibleWidget extends StatefulWidget {
  const BudgetDateCollapsibleWidget({
    super.key,
    this.initiallyExpanded = false,
    required this.content,
  });

  final bool initiallyExpanded;
  final Widget content;

  @override
  State<BudgetDateCollapsibleWidget> createState() =>
      _BudgetDateCollapsibleWidgetState();
}

class _BudgetDateCollapsibleWidgetState
    extends State<BudgetDateCollapsibleWidget> {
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
        return Column(
          children: [
            InkWell(
              onTap: () => _isExpanded.value = !snapshot,
              splashColor: Colors.transparent,
              child: ContainerWidget(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      AppIcons.icCalenderFill,
                      alignment: Alignment.center,
                      height: 24,
                      width: 24,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'April 2024',
                                style: context.textStyles.textStyle16.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.cTextDark,
                                  height: 1,
                                ),
                              ),
                              const SizedBox(width: 6),
                              InfoIconWidget(size: 16, onTap: () {}),
                              Spacer(),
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
                          const SizedBox(height: 8),

                          Text(
                            '0/2 Completed',
                            style: context.textStyles.textStyle14.copyWith(
                              color: AppColors.cTextLight,
                              height: 1,
                            ),
                          ),
                        ],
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

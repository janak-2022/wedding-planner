import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:primer_progress_bar/primer_progress_bar.dart';

class BudgetCategoryCollapsibleWidget extends StatefulWidget {
  const BudgetCategoryCollapsibleWidget({
    super.key,
    this.initiallyExpanded = false,
    required this.content,
  });

  final bool initiallyExpanded;
  final Widget content;

  @override
  State<BudgetCategoryCollapsibleWidget> createState() =>
      _BudgetCategoryCollapsibleWidgetState();
}

class _BudgetCategoryCollapsibleWidgetState
    extends State<BudgetCategoryCollapsibleWidget> {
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
                      AppIcons.icWeddingDress,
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
                                'Attire & Accessories',
                                style: context.textStyles.textStyle16.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.cTextDark,
                                  height: 1,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Spacer(),
                              ColoredLabelWidget(
                                text: "+3.000",
                                background:
                                    AppColors.pinkPrimarySwatch.shade500,
                                foreground: AppColors.pinkPrimaryDark,
                              ),
                              const SizedBox(width: 6),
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
                          PrimerProgressBar(
                            showLegend: false,
                            maxTotalValue: 2,
                            barStyle: SegmentedBarStyle(
                              gap: 0.1,
                              size: 8,
                              padding: EdgeInsets.zero,
                            ),
                            segments: List.generate(2, (index) {
                              return Segment(
                                value: 1,
                                color: Theme.of(context).primaryColor
                                    .getColorShade(index + 1, totalShades: 2),
                              );
                            }),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              ColoredLabelWidget(
                                text: "Overspend",
                                background:
                                    AppColors.pinkPrimarySwatch.shade500,
                                foreground: Colors.white,
                              ),
                              const SizedBox(width: 5),
                              Expanded(
                                child: Text(
                                  'Expenses 1,000€ paid / 4.000€ planned',
                                  style: context.textStyles.textStyle14
                                      .copyWith(
                                        color: AppColors.cTextLight,
                                        height: 1,
                                      ),
                                ),
                              ),
                            ],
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

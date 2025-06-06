import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:primer_progress_bar/primer_progress_bar.dart';

class TabChecklistDateWidget extends StatelessWidget {
  const TabChecklistDateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      children: [
        CountHeaderWidget(
          title: context.strings.totalTasks,
          items: [
            CountData(count: 3, name: context.strings.done),
            CountData(count: 3, name: context.strings.inProgress),
            CountData(count: 3, name: context.strings.todo),
          ],
        ),
        SizedBox(height: 16),
        DateCollapsibleSectionWidget(content: _CheckDateRowWidget(count: 2)),
        SizedBox(height: 10),
        DateCollapsibleSectionWidget(content: _CheckDateRowWidget(count: 2)),
        SizedBox(height: 10),
        DateCollapsibleSectionWidget(content: _CheckDateRowWidget(count: 2)),
      ],
    );
  }
}

class DateCollapsibleSectionWidget extends StatefulWidget {
  const DateCollapsibleSectionWidget({
    super.key,
    this.initiallyExpanded = false,
    required this.content,
  });

  final bool initiallyExpanded;
  final Widget content;

  @override
  State<DateCollapsibleSectionWidget> createState() =>
      _DateCollapsibleSectionWidgetState();
}

class _DateCollapsibleSectionWidgetState
    extends State<DateCollapsibleSectionWidget> {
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
                                  height: 1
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
                          PrimerProgressBar(
                            showLegend: false,
                            maxTotalValue: 2,
                            barStyle: SegmentedBarStyle(
                              gap: 0.1,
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
                          Text(
                            '1/2 Tasks Done',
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

class _CheckDateRowWidget extends StatelessWidget {
  const _CheckDateRowWidget({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: count,
      shrinkWrap: true,
      padding: EdgeInsets.only(left: 16, top: 10),
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (context, inex) {
        return Divider(height: 10, color: Colors.transparent);
      },
      itemBuilder: (context, index) {
        return _CheckDateWidget();
      },
    );
  }
}

class _CheckDateWidget extends StatelessWidget {
  const _CheckDateWidget();

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Wedding Shower',
                style: context.textStyles.textStyle14.copyWith(
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
              SizedBox(width: 8),
              ColoredLabelWidget(text: "Overdue"),
              Spacer(),
              ColoredLabelWidget(
                text: "To Do",
                backgroundColor: AppColors.greenPrimarySwatch.shade100,
                foregroundColor: AppColors.greenPrimary,
              ),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Text(
                '18 Apr',
                style: context.textStyles.textStyle14.copyWith(
                  color: AppColors.cTextLight,
                  height: 1,
                ),
              ),
              SizedBox(width: 5),
              ShortNameWidget(name: 'MC'),
              Spacer(),
              SvgPicture.asset(AppIcons.icFlag, height: 20, width: 20),
            ],
          ),
        ],
      ),
    );
  }
}

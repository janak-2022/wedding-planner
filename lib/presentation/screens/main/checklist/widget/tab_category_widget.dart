import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:primer_progress_bar/primer_progress_bar.dart';

class TabCategoryWidget extends StatelessWidget {
  const TabCategoryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      children: [
        CheckCountsWidget(
          baseColor: AppColors.greenPrimary,
          items: [
            CheckCountData(checkCount: 3, statusName: context.strings.done),
            CheckCountData(
              checkCount: 3,
              statusName: context.strings.inProgress,
            ),
            CheckCountData(checkCount: 3, statusName: context.strings.todo),
          ],
        ),
        SizedBox(height: 16),
        CategoryCollapsibleSectionWidget(
          content: _CheckCategoryRowWidget(count: 2),
        ),
        SizedBox(height: 16),
        CategoryCollapsibleSectionWidget(
          content: _CheckCategoryRowWidget(count: 2),
        ),
        SizedBox(height: 16),
        CategoryCollapsibleSectionWidget(
          content: _CheckCategoryRowWidget(count: 2),
        ),
      ],
    );
  }
}

class CategoryCollapsibleSectionWidget extends StatefulWidget {
  const CategoryCollapsibleSectionWidget({
    super.key,
    this.initiallyExpanded = false,
    required this.content,
  });
  final bool initiallyExpanded;
  final Widget content;
  @override
  State<CategoryCollapsibleSectionWidget> createState() =>
      _CategoryCollapsibleSectionWidget();
}

class _CategoryCollapsibleSectionWidget
    extends State<CategoryCollapsibleSectionWidget> {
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
              child: Container(
                padding: const EdgeInsets.only(
                  left: 12,
                  right: 12,
                  top: 12,
                  bottom: 8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.cTabBackground,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(width: 8),
                    SvgPicture.asset(AppIcons.icCamera, width: 24, height: 24),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Photo & Video',
                                style: context.textStyles.textStyle16.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.cTextDark,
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
                              fontWeight: FontWeight.w500,
                              color: AppColors.cTextLight,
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

class _CheckCategoryRowWidget extends StatelessWidget {
  const _CheckCategoryRowWidget({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: count,
      shrinkWrap: true,
      padding: EdgeInsets.only(top: 10),
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (context, inex) {
        return Divider(height: 10, color: Colors.transparent);
      },
      itemBuilder: (context, index) {
        return _CheckDateWidget(count);
      },
    );
  }
}

class _CheckDateWidget extends StatelessWidget {
  const _CheckDateWidget(this.count);

  final int count;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  Text(
                    'Wedding Shower',
                    style: context.textStyles.textStyle14.copyWith(
                      fontWeight: FontWeight.w500,
                      height: 1,
                    ),
                  ),
                  SizedBox(width: 8),
                  ChipWidget(
                    "Overdue",
                    AppColors.greenPrimarySwatch.shade900,
                    Colors.white,
                  ),
                  // : Container(),
                ],
              ),
              ChipWidget(
                "To Do",
                AppColors.greenPrimarySwatch.shade100,
                AppColors.greenPrimary,
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '18 Nov 23',
                style: context.textStyles.textStyle14.copyWith(
                  color: AppColors.cTextLight,
                  height: 1,
                ),
              ),
              SizedBox(width: 5),
              ShortNameWidget(AppColors.greenPrimarySwatch.shade200, 'MC'),
              Spacer(),
              SvgPicture.asset(AppIcons.icFlag, height: 24, width: 24),
            ],
          ),
        ],
      ),
    );
  }
}

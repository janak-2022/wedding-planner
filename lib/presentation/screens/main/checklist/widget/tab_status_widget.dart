import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabStatusCheckListWidget extends StatelessWidget {
  const TabStatusCheckListWidget({super.key});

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
        CollapsibleSectionWidget(
          title: context.strings.done,
          count: 3,
          content: _CheckListWidget(count: 3),
        ),
        SizedBox(height: 16),
        CollapsibleSectionWidget(
          title: context.strings.inProgress,
          count: 3,
          content: _CheckListWidget(count: 3),
        ),
        SizedBox(height: 16),
        CollapsibleSectionWidget(
          title: context.strings.todo,
          count: 3,
          content: _CheckListWidget(count: 3),
        ),
      ],
    );
  }
}

class _CheckListWidget extends StatelessWidget {
  const _CheckListWidget({required this.count});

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
        return _CheckInfoWidget();
      },
    );
  }
}

class _CheckInfoWidget extends StatelessWidget {
  const _CheckInfoWidget();

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Wedding Shower',
                style: context.textStyles.textStyle14.copyWith(
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
              SizedBox(height: 8),
              Row(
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
                ],
              ),
            ],
          ),
          Spacer(),
          SvgPicture.asset(AppIcons.icFlag, height: 24, width: 24),
        ],
      ),
    );
  }
}

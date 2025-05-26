import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabRelationshipWidget extends StatelessWidget {
  const TabRelationshipWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      children: [
        GuestCounterWidget(
          baseColor: AppColors.bluePrimary,
          items: [
            CountData(guestCount: 12, statusName: context.strings.brideFamily),
            CountData(guestCount: 16, statusName: context.strings.groomFamily),
            CountData(guestCount: 3, statusName: context.strings.others),
          ],
        ),
        SizedBox(height: 16),
        CollapsibleSectionWidget(
          title: context.strings.brideFamily,
          count: 12,
          content: _RelationshipListWidget(count: 12),
        ),
        SizedBox(height: 16),
        CollapsibleSectionWidget(
          title: context.strings.groomFamily,
          count: 16,
          content: _RelationshipListWidget(count: 16),
        ),
        SizedBox(height: 16),
        CollapsibleSectionWidget(
          title: context.strings.others,
          count: 3,
          content: _RelationshipListWidget(count: 3),
        ),
      ],
    );
  }
}

class _RelationshipListWidget extends StatelessWidget {
  const _RelationshipListWidget({required this.count});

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
        return _GuestInfoWidget();
      },
    );
  }
}

class _GuestInfoWidget extends StatelessWidget {
  const _GuestInfoWidget();

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Thomas Fischer',
                style: context.textStyles.textStyle14.copyWith(
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Bride Family',
                style: context.textStyles.textStyle12.copyWith(height: 1),
              ),
            ],
          ),
          Spacer(),
          ContainerWidget(
            background: AppColors.bluePrimary,
            padding: EdgeInsets.symmetric(vertical: 4, horizontal: 10),
            child: Text(
              'Attending',
              style: context.textStyles.textStyle10.copyWith(
                fontWeight: FontWeight.w500,
                color: Colors.white,
                height: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

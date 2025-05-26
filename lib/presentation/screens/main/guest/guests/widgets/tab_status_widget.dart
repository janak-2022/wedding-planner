import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabStatusWidget extends StatelessWidget {
  const TabStatusWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      children: [
        GuestCounterWidget(
          baseColor: AppColors.bluePrimary,
          items: [
            CountData(guestCount: 8, statusName: context.strings.attending),
            CountData(guestCount: 8, statusName: context.strings.declined),
            CountData(guestCount: 9, statusName: context.strings.invited),
            CountData(guestCount: 8, statusName: context.strings.toInvite),
          ],
        ),
        SizedBox(height: 16),
        CollapsibleSectionWidget(
          title: context.strings.toInvite,
          count: 8,
          content: _GuestListWidget(count: 8),
        ),
        SizedBox(height: 16),
        CollapsibleSectionWidget(
          title: context.strings.invited,
          count: 9,
          content: _GuestListWidget(count: 9),
        ),
        SizedBox(height: 16),
        CollapsibleSectionWidget(
          title: context.strings.declined,
          count: 8,
          content: _GuestListWidget(count: 8),
        ),
        SizedBox(height: 16),
        CollapsibleSectionWidget(
          title: context.strings.attending,
          count: 8,
          content: _GuestListWidget(count: 8),
        ),
      ],
    );
  }
}

class _GuestListWidget extends StatelessWidget {
  const _GuestListWidget({required this.count});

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
        return CollapsibleWidget(
          title: (snapshot) => _GuestInfoWidget(expanded: snapshot),
          content: _GuestMemberList(),
        );
      },
    );
  }
}

class _GuestInfoWidget extends StatelessWidget {
  const _GuestInfoWidget({required this.expanded});

  final bool expanded;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Marie Carter +1',
                style: context.textStyles.textStyle14.copyWith(
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  _MemberShortNameWidget(),
                  SizedBox(width: 5),
                  _MemberShortNameWidget(),
                  SizedBox(width: 5),
                  _MemberShortNameWidget(),
                ],
              ),
            ],
          ),
          Spacer(),
          ContainerWidget(
            background: AppColors.bluePrimarySwatch.shade200,
            padding: EdgeInsets.symmetric(vertical: 4, horizontal: 10),
            child: Text(
              'Bride Family',
              style: context.textStyles.textStyle12.copyWith(
                fontWeight: FontWeight.w500,
                color: AppColors.cTextBlue,
                height: 1,
              ),
            ),
          ),
          SizedBox(width: 8),
          Transform.rotate(
            angle: expanded ? math.pi / 2 : -math.pi / 2,
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 16,
              color: AppColors.cInputIcon,
            ),
          ),
        ],
      ),
    );
  }
}

class _MemberShortNameWidget extends StatelessWidget {
  const _MemberShortNameWidget();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 20,
      width: 20,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.bluePrimarySwatch.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        'MC',
        style: context.textStyles.textStyle8.copyWith(
          fontWeight: FontWeight.w500,
          height: 1,
        ),
      ),
    );
  }
}

class _GuestMemberList extends StatelessWidget {
  const _GuestMemberList();

  @override
  Widget build(BuildContext context) {
    return BorderedContainerWidget(
      child: ListView.separated(
        itemCount: 2,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        separatorBuilder: (context, index) {
          return Divider(height: 10, color: Colors.transparent);
        },
        itemBuilder: (context, index) {
          return ContainerWidget(
            background: AppColors.cTabBackground,
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Mahesh Cill',
                  style: context.textStyles.textStyle14.copyWith(
                    fontWeight: FontWeight.w500,
                    height: 1,
                  ),
                ),
                TextButton(
                  child: Text(
                    'Adult',
                    style: context.textStyles.textStyle12.copyWith(
                      fontWeight: FontWeight.w500,
                      color: AppColors.cTextBlue,
                    ),
                  ),
                  onPressed: () {},
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

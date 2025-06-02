import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabStatusWidget extends StatelessWidget {
  const TabStatusWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GuestsCubit, GuestsState>(
      builder: (context, state) {
        return state.maybeWhen(
          success: (items) {
            final toInvited = items.where((e) => e.status == Status.toInvite);
            final invited = items.where((e) => e.status == Status.invited);
            final attending = items.where((e) => e.status == Status.accepted);
            final declined = items.where((e) => e.status == Status.declined);

            return ListView(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              children: [
                GuestCounterWidget(
                  baseColor: AppColors.bluePrimary,
                  items: [
                    CountData(
                      guestCount: attending.length,
                      statusName: context.strings.attending,
                    ),
                    CountData(
                      guestCount: declined.length,
                      statusName: context.strings.declined,
                    ),
                    CountData(
                      guestCount: invited.length,
                      statusName: context.strings.invited,
                    ),
                    CountData(
                      guestCount: toInvited.length,
                      statusName: context.strings.toInvite,
                    ),
                  ],
                ),
                SizedBox(height: 16),
                CollapsibleSectionWidget(
                  title: context.strings.toInvite,
                  count: toInvited.length,
                  content: _GuestListWidget(items: toInvited.toList()),
                ),
                SizedBox(height: 16),
                CollapsibleSectionWidget(
                  title: context.strings.invited,
                  count: invited.length,
                  content: _GuestListWidget(items: invited.toList()),
                ),
                SizedBox(height: 16),
                CollapsibleSectionWidget(
                  title: context.strings.declined,
                  count: declined.length,
                  content: _GuestListWidget(items: declined.toList()),
                ),
                SizedBox(height: 16),
                CollapsibleSectionWidget(
                  title: context.strings.attending,
                  count: attending.length,
                  content: _GuestListWidget(items: attending.toList()),
                ),
              ],
            );
          },
          orElse: () => Center(child: LoadingWidget()),
        );
      },
    );
  }
}

class _GuestListWidget extends StatelessWidget {
  const _GuestListWidget({required this.items});

  final List<Guest> items;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: items.length,
      shrinkWrap: true,
      padding: EdgeInsets.only(top: 10),
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (context, inex) {
        return Divider(height: 10, color: Colors.transparent);
      },
      itemBuilder: (context, index) {
        return (items[index].companions?.isNotEmpty ?? false)
            ? CollapsibleWidget(
                title: (snapshot) {
                  return _GuestInfoWidget(
                    item: items[index],
                    expanded: snapshot,
                  );
                },
                content: _GuestMemberList(items: items[index].companions ?? []),
              )
            : _GuestInfoWidget(item: items[index], expanded: false);
      },
    );
  }
}

class _GuestInfoWidget extends StatelessWidget {
  const _GuestInfoWidget({required this.item, required this.expanded});

  final Guest item;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final companion = (item.companionCount ?? 0) > 0
        ? '+${item.companionCount ?? 0}'
        : '';

    return ContainerWidget(
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${item.fullName} ${companion}',
                style: context.textStyles.textStyle14.copyWith(
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
              _ShortCompanionsWidget(items: item.companions ?? []),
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
              color: (item.companions?.isNotEmpty ?? false)
                  ? AppColors.cInputIcon
                  : Colors.transparent,
            ),
          ),
        ],
      ),
    );
  }
}

class _ShortCompanionsWidget extends StatelessWidget {
  const _ShortCompanionsWidget({required this.items});

  final List<Companion> items;

  @override
  Widget build(BuildContext context) {
    return items.isNotEmpty.when(() {
      return Padding(
        padding: EdgeInsets.only(top: 8),
        child: Wrap(
          spacing: 6,
          runSpacing: 6,
          children: List.generate(items.length, (index) {
            final name = items[index].fullName;
            return ShortNameWidget(name: name ?? '');
          }),
        ),
      );
    }, () => SizedBox.shrink());
  }
}

class _GuestMemberList extends StatelessWidget {
  const _GuestMemberList({required this.items});

  final List<Companion> items;

  @override
  Widget build(BuildContext context) {
    return items.isEmpty
        ? SizedBox.shrink()
        : BorderedContainerWidget(
            child: ListView.separated(
              itemCount: items.length,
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
                        items[index].fullName ?? '',
                        style: context.textStyles.textStyle14.copyWith(
                          fontWeight: FontWeight.w500,
                          height: 1,
                        ),
                      ),
                      TextButton(
                        child: Text(
                          items[index].ageGroup?.name.capitalize() ?? '',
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

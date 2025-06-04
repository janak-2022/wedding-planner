import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabTableWidget extends StatelessWidget {
  const TabTableWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

    return cubit.state.maybeWhen(
      success: () {
        return ValueListenableBuilder(
          valueListenable: cubit.table,
          builder: (_, snapshot, _) {
            final counts = snapshot.reversed.toList();
            return ListView(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              children: [
                GuestCounterWidget(
                  baseColor: AppColors.bluePrimary,
                  items: List.generate(counts.length, (index) {
                    return CountData(
                      guestCount: counts[index].count,
                      statusName: counts[index].groupValue,
                    );
                  }),
                ),
                SizedBox(height: 16),
                ListView.separated(
                  itemCount: snapshot.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  separatorBuilder: (_, _) => SizedBox(height: 16),
                  itemBuilder: (_, index) {
                    return CollapsibleSectionWidget(
                      title: snapshot[index].groupValue,
                      count: snapshot[index].count,
                      content: _TableListWidget(
                        items: snapshot[index].tables,
                        onTap: (item) {
                          cubit.onGuestDetails(context, id: item.id);
                        },
                      ),
                    );
                  },
                ),
              ],
            );
          },
        );
      },
      failed: (error) {
        return NoDataFoundWidget(
          image: AppIcons.icNoGuestData,
          title: context.strings.noGuestTitle,
          description: context.strings.noGuestDescription,
        );
      },
      orElse: () => Center(child: LoadingWidget()),
    );
  }
}

class _TableListWidget extends StatelessWidget {
  const _TableListWidget({required this.items, required this.onTap});

  final List<GuestTable> items;
  final void Function(Guest item) onTap;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: items.length,
      shrinkWrap: true,
      padding: EdgeInsets.only(top: 10),
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (_, inex) {
        return Divider(height: 10, color: Colors.transparent);
      },
      itemBuilder: (_, index) {
        if (items[index].tableName.isNotEmpty) {
          return CollapsibleWidget(
            title: (snapshot) {
              return _TableInfoWidget(item: items[index], expanded: snapshot);
            },
            content: _TableContentWidget(
              items: items[index].guests,
              onTap: onTap,
            ),
          );
        } else {
          return _TableContentWidget(items: items[index].guests, onTap: onTap);
        }
      },
    );
  }
}

class _TableInfoWidget extends StatelessWidget {
  const _TableInfoWidget({required this.item, required this.expanded});

  final GuestTable item;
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
                item.tableName,
                style: context.textStyles.textStyle14.copyWith(
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
              SizedBox(height: 8),
              Text(
                '${item.tableAllocated}/${item.tableCapacity}',
                style: context.textStyles.textStyle12.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.cTextBlue,
                  height: 1,
                ),
              ),
            ],
          ),
          Spacer(),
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

class _TableContentWidget extends StatelessWidget {
  const _TableContentWidget({required this.items, required this.onTap});

  final List<Guest> items;
  final void Function(Guest item) onTap;

  @override
  Widget build(BuildContext context) {
    return BorderedContainerWidget(
      child: ListView.separated(
        itemCount: items.length,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        separatorBuilder: (_, __) => SizedBox(height: 16),
        itemBuilder: (context, index) {
          return InkWell(
            splashColor: Colors.transparent,
            onTap: () => onTap.call(items[index]),
            child: _TableDetailWidget(item: items[index]),
          );
        },
      ),
    );
  }
}

class _TableDetailWidget extends StatelessWidget {
  const _TableDetailWidget({required this.item});

  final Guest item;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.fullName,
                style: context.textStyles.textStyle14.copyWith(
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
              ...item.relationship != null
                  ? [
                      SizedBox(height: 8),
                      Text(
                        item.relationship?.name ?? '',
                        style: context.textStyles.textStyle12.copyWith(
                          height: 1,
                        ),
                      ),
                    ]
                  : [],
            ],
          ),
          Spacer(),
          ContainerWidget(
            background: AppColors.bluePrimary,
            padding: EdgeInsets.symmetric(vertical: 4, horizontal: 10),
            child: Text(
              item.status?.localizedValue(context) ?? '',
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

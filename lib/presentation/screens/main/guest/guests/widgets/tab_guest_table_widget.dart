import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabGuestTableWidget extends BaseTabContainerWidget {
  const TabGuestTableWidget({super.key});

  String _getTitle(BuildContext context, String name) {
    if (name == 'notAllocated') {
      return context.strings.notAllocated;
    } else if (name == 'partiallyFilled') {
      return context.strings.partiallyFilled;
    } else if (name == 'allocatedFully') {
      return context.strings.allocatedFully;
    }
    return context.strings.notSelected;
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

    return RefreshIndicator(
      key: cubit.tableRefreshKey,
      onRefresh: () => cubit.getGuests(refresh: true),
      child: BlocBuilder<GuestsCubit, GuestsState>(
        buildWhen: (_, state) => state.maybeWhen(
          loading: () => cubit.table.value.isEmpty,
          refresh: () => false,
          orElse: () => true,
        ),
        builder: (context, state) {
          return cubit.state.maybeWhen(
            success: () {
              return ValueListenableBuilder(
                valueListenable: cubit.table,
                builder: (_, snapshot, _) {
                  final counts = snapshot.reversed.toList();
                  return ListView(
                    padding: EdgeInsets.fromLTRB(
                      20,
                      20,
                      20,
                      cubit.selection.value ? 100 : 90,
                    ),
                    children: [
                      CountHeaderWidget(
                        title: context.strings.totalGuests,
                        items: List.generate(counts.length, (index) {
                          return CountData(
                            count: counts[index].count,
                            name: _getTitle(context, counts[index].groupName),
                          );
                        }),
                      ),
                      SizedBox(height: 16),
                      _GuestTableContentWidget(items: snapshot),
                    ],
                  );
                },
              );
            },
            failed: (error) {
              return Center(
                child: NoDataFoundWidget(
                  image: AppIcons.icNoGuestData,
                  title: context.strings.noGuestTitle,
                  description: context.strings.noGuestDescription,
                ),
              );
            },
            orElse: () => Center(child: LoadingWidget()),
          );
        },
      ),
    );
  }
}

class _GuestTableContentWidget extends StatelessWidget {
  const _GuestTableContentWidget({required this.items});

  final List<GuestGroup> items;

  String _getTitle(BuildContext context, String name) {
    if (name == 'notAllocated') {
      return context.strings.notAllocated;
    } else if (name == 'partiallyFilled') {
      return context.strings.partiallyFilled;
    } else if (name == 'allocatedFully') {
      return context.strings.allocatedFully;
    }
    return context.strings.notSelected;
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

    return ListView.separated(
      itemCount: items.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (_, _) => SizedBox(height: 10),
      itemBuilder: (_, index) {
        final item = items[index];

        return CollapsibleSectionWidget(
          title: _getTitle(context, item.groupName),
          count: item.count,
          selectionWidget: cubit.selection.value
              ? Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: CheckboxWidget(
                    value: item.isTableSelected,
                    size: 20,
                    onChanged: (value) {
                      final t = item.toggleTableSelection(value);
                      final items = [...this.items]..[index] = t;
                      cubit.table.value = items;
                      cubit.onUpdateCounter();
                    },
                  ),
                )
              : SizedBox.shrink(),
          content: _TableListWidget(
            items: item.tables,
            onTap: (value, i) {
              final tables = [...item.tables]..[i] = value;
              final t = item.copyWith(tables: tables);
              final items = [...this.items]..[index] = t;
              cubit.table.value = items;
              cubit.onUpdateCounter();
            },
            onGuestTap: (value, index) {
              cubit.onGuestDetails(context, id: value.id);
            },
          ),
        );
      },
    );
  }
}

class _TableListWidget extends StatelessWidget {
  const _TableListWidget({
    required this.items,
    required this.onTap,
    required this.onGuestTap,
  });

  final List<GuestTable> items;
  final void Function(GuestTable item, int index) onTap;
  final void Function(Guest item, int index) onGuestTap;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

    return ListView.separated(
      itemCount: items.length,
      shrinkWrap: true,
      padding: EdgeInsets.only(left: 16, top: items.isNotEmpty ? 10 : 0),
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (_, inex) {
        return Divider(height: 10, color: Colors.transparent);
      },
      itemBuilder: (_, index) {
        final item = items[index];

        if (item.tableName.isNotEmpty) {
          return CollapsibleWidget(
            title: (snapshot) {
              return _TableInfoWidget(
                item: item,
                expanded: snapshot,
                onTap: (item) => onTap.call(item, index),
              );
            },
            content: _TableContentWidget(
              items: item.guests,
              onTap: (value, i) {
                if (cubit.selection.value) {
                  final items = [...item.guests]..[i] = value;
                  onTap.call(item.copyWith(guests: items), index);
                } else {
                  onGuestTap(value, index);
                }
              },
            ),
          );
        } else {
          return _TableContentWidget(
            items: item.guests,
            onTap: (value, i) {
              if (cubit.selection.value) {
                final items = [...item.guests]..[i] = value;
                onTap.call(item.copyWith(guests: items), index);
              } else {
                onGuestTap(value, index);
              }
            },
          );
        }
      },
    );
  }
}

class _TableInfoWidget extends StatelessWidget {
  const _TableInfoWidget({
    required this.item,
    required this.expanded,
    required this.onTap,
  });

  final GuestTable item;
  final bool expanded;
  final void Function(GuestTable item) onTap;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

    return ContainerWidget(
      child: Row(
        children: [
          cubit.selection.value
              ? Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: CheckboxWidget(
                    value: item.isGuestSelected,
                    size: 20,
                    onChanged: (value) {
                      onTap.call(item.toggleSelection(value));
                    },
                  ),
                )
              : SizedBox(height: 20),
          Expanded(
            child: Column(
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
                    color: Theme.of(context).primaryColorDark,
                    height: 1,
                  ),
                ),
              ],
            ),
          ),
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
  final void Function(Guest item, int index) onTap;

  @override
  Widget build(BuildContext context) {
    return BorderedContainerWidget(
      child: ListView.separated(
        itemCount: items.length,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        separatorBuilder: (_, __) => SizedBox(height: 10),
        itemBuilder: (context, index) {
          return InkWell(
            splashColor: Colors.transparent,
            onTap: () => onTap.call(items[index], index),
            child: _TableDetailWidget(
              item: items[index],
              onTap: (value) => onTap.call(value, index),
            ),
          );
        },
      ),
    );
  }
}

class _TableDetailWidget extends StatelessWidget {
  const _TableDetailWidget({required this.item, required this.onTap});

  final Guest item;
  final void Function(Guest item) onTap;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

    return ContainerWidget(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          cubit.selection.value
              ? Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: CheckboxWidget(
                    value: item.isSelected,
                    size: 20,
                    onChanged: (value) {
                      onTap.call(item.toggleSelection(value));
                    },
                  ),
                )
              : SizedBox(height: 20),
          Expanded(
            child: Column(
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
          ),
          ColoredLabelWidget(text: item.status?.localizedValue(context) ?? ''),
        ],
      ),
    );
  }
}

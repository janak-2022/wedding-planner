import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabGuestStatusWidget extends BaseTabContainerWidget {
  const TabGuestStatusWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

    return RefreshIndicator(
      key: cubit.statusRefreshKey,
      onRefresh: () => cubit.getGuests(refresh: true),
      child: BlocBuilder<GuestsCubit, GuestsState>(
        buildWhen: (_, state) => state.maybeWhen(
          loading: () => cubit.status.value.isEmpty,
          refresh: () => false,
          orElse: () => true,
        ),
        builder: (context, state) {
          return state.maybeWhen(
            success: () {
              return ValueListenableBuilder(
                valueListenable: cubit.status,
                builder: (_, snapshot, _) {
                  final counts = snapshot.reversed.toList();
                  return ValueListenableBuilder(
                    valueListenable: cubit.filter,
                    builder: (_, filter, _) {
                      final items = snapshot.where((e) {
                        if (filter.status == null) return true;
                        return e.groupName == filter.status!.toJson();
                      }).toList();

                      if (items.isEmpty) {
                        return SizedBox.shrink();
                      }

                      return ListView(
                        padding: EdgeInsets.symmetric(
                          vertical: 20,
                          horizontal: 20,
                        ),
                        children: [
                          CountHeaderWidget(
                            title: context.strings.totalGuests,
                            items: List.generate(counts.length, (index) {
                              final status = Status.fromString(
                                counts[index].groupName,
                              );

                              return CountData(
                                count: counts[index].count,
                                name: status?.localizedValue(context) ?? '',
                              );
                            }),
                          ),
                          SizedBox(height: 16),
                          _GuestStatusContentWidget(items: items),
                          SizedBox(height: cubit.selection.value ? 80 : 70),
                        ],
                      );
                    },
                  );
                },
              );
            },
            failed: (error) {
              return Center(
                child: NoDataFoundWidget(
                  image: AppImages.imgNoGuestData,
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

class _GuestStatusContentWidget extends StatelessWidget {
  const _GuestStatusContentWidget({required this.items});

  final List<GuestGroup> items;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

    return ListView.separated(
      itemCount: items.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (_, __) => SizedBox(height: 10),
      itemBuilder: (_, index) {
        final item = items[index];

        final status = Status.fromString(item.groupName);

        return CollapsibleSectionWidget(
          key: ValueKey(item.groupName),
          title: status?.localizedValue(context) ?? '',
          count: item.count.toString(),
          selectionWidget: cubit.selection.value
              ? Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: CheckboxWidget(
                    value: item.isGuestSelected,
                    size: 20,
                    onChanged: (value) {
                      final t = item.toggleGuestSelection(value);

                      final index = cubit.status.value.indexWhere(
                        (e) => e.groupName == t.groupName,
                      );

                      cubit.status.value = [...cubit.status.value]..[index] = t;
                      cubit.onUpdateCounter();
                    },
                  ),
                )
              : SizedBox.shrink(),
          content: _GuestListWidget(
            items: item.guests,
            onTap: (value, i) {
              if (cubit.selection.value) {
                final guests = [...item.guests]..[i] = value;
                final t = item.copyWith(guests: guests);

                final index = cubit.status.value.indexWhere(
                  (e) => e.groupName == t.groupName,
                );

                cubit.status.value = [...cubit.status.value]..[index] = t;
                cubit.onUpdateCounter();
              } else {
                if (value.isCompanion) {
                  cubit.onGuestDetails(context, id: value.mainGuest?.id);
                } else {
                  cubit.onGuestDetails(context, id: value.id);
                }
              }
            },
          ),
        );
      },
    );
  }
}

class _GuestListWidget extends StatelessWidget {
  const _GuestListWidget({required this.items, required this.onTap});

  final List<Guest> items;
  final void Function(Guest item, int index) onTap;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: items.length,
      shrinkWrap: true,
      padding: EdgeInsets.only(left: 16, top: items.isNotEmpty ? 10 : 0),
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (_, _) => SizedBox(height: 10),
      itemBuilder: (context, index) {
        final item = items[index];

        return item.companions.isNotEmpty
            ? CollapsibleWidget(
                title: (snapshot) {
                  return _GuestInfoWidget(
                    item: item,
                    expanded: snapshot,
                    onTap: (item) => onTap.call(item, index),
                  );
                },
                content: _GuestMemberList(
                  items: item.companions,
                  onTap: (value, i) {
                    final t = [...item.companions]..[i] = value;
                    onTap.call(item.copyWith(companions: t), index);
                  },
                ),
              )
            : item.isCompanion
            ? _GuestCompanionWidget(item: item, index: index, onTap: onTap)
            : _GuestInfoWidget(
                item: item,
                expanded: false,
                onTap: (item) => onTap.call(item, index),
              );
      },
    );
  }
}

class _GuestInfoWidget extends StatelessWidget {
  const _GuestInfoWidget({
    required this.item,
    required this.expanded,
    required this.onTap,
  });

  final Guest item;
  final bool expanded;
  final void Function(Guest item) onTap;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

    final companion = item.companionCount > 0 ? '+${item.companionCount}' : '';

    return ContainerWidget(
      child: Row(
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
            child: InkWell(
              splashColor: Colors.transparent,
              onTap: () {
                if (cubit.selection.value) {
                  onTap.call(item.toggleSelection(!item.isSelected));
                } else {
                  onTap.call(item);
                }
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${item.fullName} ${companion}',
                    style: context.textStyles.textStyle14.copyWith(
                      fontWeight: FontWeight.w500,
                      height: 1,
                    ),
                  ),
                  _ShortCompanionsWidget(items: item.companions),
                ],
              ),
            ),
          ),
          item.relationship != null
              ? ColoredLabelWidget(
                  text: item.relationship?.name ?? '',
                  background: AppColors.bluePrimarySwatch.shade200,
                  foreground: Theme.of(context).primaryColorDark,
                )
              : SizedBox.shrink(),
          SizedBox(width: 8),
          Transform.rotate(
            angle: expanded ? math.pi / 2 : -math.pi / 2,
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 16,
              color: item.companions.isNotEmpty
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

  final List<Guest> items;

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
            return ShortNameWidget(name: name);
          }),
        ),
      );
    }, () => SizedBox.shrink());
  }
}

class _GuestMemberList extends StatelessWidget {
  const _GuestMemberList({required this.items, required this.onTap});

  final List<Guest> items;
  final void Function(Guest value, int index) onTap;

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
                return _GuestCompanionWidget(
                  item: items[index],
                  index: index,
                  onTap: onTap,
                );
              },
            ),
          );
  }
}

class _GuestCompanionWidget extends StatelessWidget {
  const _GuestCompanionWidget({
    required this.item,
    required this.index,
    required this.onTap,
  });

  final Guest item;
  final int index;
  final void Function(Guest value, int index) onTap;

  String getMainGuestName(BuildContext context, String name) {
    if (name.isNotEmpty) {
      return '${name.firstName}\'s ${context.strings.companion}';
    }

    return '';
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

    return InkWell(
      splashColor: Colors.transparent,
      onTap: () {
        if (cubit.selection.value) {
          onTap.call(item.copyWith(selected: !item.isSelected), index);
        } else {
          onTap.call(item, index);
        }
      },
      child: ContainerWidget(
        background: AppColors.cTabBackground,
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            cubit.selection.value
                ? Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: CheckboxWidget(
                      value: item.selected,
                      size: 20,
                      onChanged: (value) {
                        onTap.call(item.copyWith(selected: value), index);
                      },
                    ),
                  )
                : SizedBox(height: 20),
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
                ...item.mainGuest != null
                    ? [
                        SizedBox(height: 8),
                        ColoredLabelWidget(
                          text: getMainGuestName(
                            context,
                            item.mainGuest?.fullName ?? '',
                          ),
                          background: AppColors.bluePrimarySwatch.shade200,
                          foreground: Theme.of(context).primaryColorDark,
                        ),
                      ]
                    : [],
              ],
            ),
            Spacer(),
            TextButton(
              child: Text(
                item.ageGroup?.name.capitalize() ?? '',
                style: context.textStyles.textStyle12.copyWith(
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).primaryColorDark,
                ),
              ),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}

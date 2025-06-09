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
      key: cubit.refreshKey,
      onRefresh: () => cubit.getGuests(refresh: true),
      child: BlocBuilder<GuestsCubit, GuestsState>(
        buildWhen: (_, state) => state.maybeWhen(
          loading: () => cubit.status.value.isEmpty,
          refresh: () => false,
          orElse: () => true,
        ),
        builder: (context, state) {
          return cubit.state.maybeWhen(
            success: () {
              return ValueListenableBuilder(
                valueListenable: cubit.status,
                builder: (_, snapshot, child) {
                  final counts = snapshot.reversed.toList();
                  return ValueListenableBuilder(
                    valueListenable: cubit.filter,
                    builder: (context, filter, _) {
                      final items = snapshot.where((e) {
                        if (filter.status == null) return true;
                        return e.groupName == filter.status!.toJson();
                      }).toList();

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
                          ListView.separated(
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
                                count: item.count,
                                selectionWidget: cubit.selection.value
                                    ? Padding(
                                        padding: EdgeInsets.only(right: 10),
                                        child: CheckboxWidget(
                                          value: item.isSelected,
                                          size: 20,
                                          onChanged: (value) {
                                            final t = item.toggleSelection(
                                              value,
                                            );
                                            final items = [...snapshot]
                                              ..[index] = t;
                                            cubit.status.value = items;
                                          },
                                        ),
                                      )
                                    : SizedBox.shrink(),
                                content: _GuestListWidget(
                                  items: item.guests,
                                  onTap: (value, i) {
                                    if (cubit.selection.value) {
                                      final guests = [...item.guests]
                                        ..[i] = value;
                                      final t = item.copyWith(guests: guests);
                                      final items = [...snapshot]..[index] = t;
                                      cubit.status.value = items;
                                    } else {
                                      cubit.onGuestDetails(
                                        context,
                                        id: value.id,
                                      );
                                    }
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
        },
      ),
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
      separatorBuilder: (context, inex) {
        return Divider(height: 10, color: Colors.transparent);
      },
      itemBuilder: (context, index) {
        return items[index].companions.isNotEmpty
            ? CollapsibleWidget(
                title: (snapshot) {
                  return _GuestInfoWidget(
                    item: items[index],
                    expanded: snapshot,
                    onTap: (item) => onTap.call(item, index),
                  );
                },
                content: _GuestMemberList(
                  items: items[index].companions,
                  onTap: (value, i) {
                    final t = [...items[index].companions]..[i] = value;
                    onTap.call(items[index].copyWith(companions: t), index);
                  },
                ),
              )
            : _GuestInfoWidget(
                item: items[index],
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
              onTap: () => onTap.call(item),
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
                  backgroundColor: AppColors.bluePrimarySwatch.shade200,
                  foregroundColor: Theme.of(context).primaryColorDark,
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
            return ShortNameWidget(name: name);
          }),
        ),
      );
    }, () => SizedBox.shrink());
  }
}

class _GuestMemberList extends StatelessWidget {
  const _GuestMemberList({required this.items, required this.onTap});

  final List<Companion> items;
  final void Function(Companion value, int index) onTap;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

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
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      cubit.selection.value
                          ? Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: CheckboxWidget(
                                value: items[index].selected,
                                size: 20,
                                onChanged: (value) {
                                  onTap.call(
                                    items[index].copyWith(selected: value),
                                    index,
                                  );
                                },
                              ),
                            )
                          : SizedBox(height: 20),
                      Text(
                        items[index].fullName,
                        style: context.textStyles.textStyle14.copyWith(
                          fontWeight: FontWeight.w500,
                          height: 1,
                        ),
                      ),
                      Spacer(),
                      TextButton(
                        child: Text(
                          items[index].ageGroup?.name.capitalize() ?? '',
                          style: context.textStyles.textStyle12.copyWith(
                            fontWeight: FontWeight.w500,
                            color: Theme.of(context).primaryColorDark,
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

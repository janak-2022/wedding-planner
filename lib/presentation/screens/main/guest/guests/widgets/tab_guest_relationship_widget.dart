import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabGuestRelationshipWidget extends BaseTabContainerWidget {
  const TabGuestRelationshipWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

    return RefreshIndicator(
      key: cubit.relationRefreshKey,
      onRefresh: () async => await cubit.getGuests(tab: GuestTabs.relationship, refresh: true),
      child: BlocBuilder<GuestsCubit, GuestsState>(
        buildWhen: (_, state) => state.maybeWhen(
          loading: () => cubit.relationship.value.isEmpty,
          refresh: () => false,
          orElse: () => true,
        ),
        builder: (context, state) {
          return cubit.state.maybeWhen(
            success: () {
              return ValueListenableBuilder(
                valueListenable: cubit.relationship,
                builder: (_, snapshot, _) {
                  return ListView(
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                    children: [
                      _CountsHeaderWidget(),
                      SizedBox(height: 16),
                      snapshot.isNotEmpty
                          ? _GuestRelationshipContentWidget(items: snapshot)
                          : Padding(
                              padding: const EdgeInsets.only(top: 100),
                              child: NoDataFoundWidget(
                                image: AppImages.imgNoGuestData,
                                title: context.strings.noGuestTitle,
                                description: context.strings.noGuestDescription,
                              ),
                            ),
                      SizedBox(height: cubit.selection.value ? 80 : 70),
                    ],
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
                  onRetry: ()=> cubit.relationRefreshKey.currentState?.show(),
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

class _CountsHeaderWidget extends StatelessWidget {
  const _CountsHeaderWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.counts,
      builder: (context, snapshot, _) {
        final counts = snapshot.getRelationship(context);

        return CountHeaderWidget(
          title: context.strings.totalGuests,
          total: snapshot.total.toString(),
          items: List.generate(counts.length, (index) {
            return CountData(
              count: counts[index].count,
              name: counts[index].groupName,
            );
          }),
        );
      },
    );
  }
}

class _GuestRelationshipContentWidget extends StatelessWidget {
  const _GuestRelationshipContentWidget({required this.items});

  final List<GuestGroup> items;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

    return ListView.separated(
      itemCount: items.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (_, __) => SizedBox(height: 16),
      itemBuilder: (_, index) {
        final item = items[index];

        return CollapsibleSectionWidget(
          title: item.groupName.isNotEmpty ? item.groupName : context.strings.others,
          count: item.count.toString(),
          selectionWidget: cubit.selection.value
              ? Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: CheckboxWidget(
                    value: item.isGuestSelected,
                    size: 20,
                    onChanged: (value) {
                      final t = item.toggleGuestSelection(value);
                      final items = [...this.items]..[index] = t;
                      cubit.relationship.value = items;
                      cubit.onUpdateCounter();
                    },
                  ),
                )
              : SizedBox.shrink(),
          content: _RelationshipListWidget(
            items: item.guests,
            onTap: (value, i) {
              if (cubit.selection.value) {
                final guests = [...item.guests]..[i] = value;
                final t = item.copyWith(guests: guests);
                final items = [...this.items]..[index] = t;
                cubit.relationship.value = items;
                cubit.onUpdateCounter();
              } else {
                cubit.onGuestDetails(context, id: value.mainGuest?.id ?? value.id);
              }
            },
          ),
        );
      },
    );
  }
}

class _RelationshipListWidget extends StatelessWidget {
  const _RelationshipListWidget({required this.items, required this.onTap});

  final List<Guest> items;
  final void Function(Guest item, int index) onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 16, top: items.isNotEmpty ? 10 : 0),
      child: ListView.separated(
        itemCount: items.length,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        separatorBuilder: (context, inex) {
          return Divider(height: 10, color: Colors.transparent);
        },
        itemBuilder: (context, index) {
          return InkWell(
            splashColor: Colors.transparent,
            onTap: () => onTap.call(items[index], index),
            child: _GuestInfoWidget(
              item: items[index],
              onTap: (item) => onTap.call(item, index),
            ),
          );
        },
      ),
    );
  }
}

class _GuestInfoWidget extends StatelessWidget {
  const _GuestInfoWidget({required this.item, required this.onTap});

  final Guest item;
  final void Function(Guest item) onTap;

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

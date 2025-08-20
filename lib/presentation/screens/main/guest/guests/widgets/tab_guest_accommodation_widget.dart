import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabGuestAccommodationWidget extends BaseTabContainerWidget {
  const TabGuestAccommodationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

    return RefreshIndicator(
      key: cubit.accommodationRefreshKey,
      onRefresh: () async => await cubit.getGuests(tab: GuestTabs.accommodation, refresh: true),
      child: BlocBuilder<GuestsCubit, GuestsState>(
        buildWhen: (_, state) => state.maybeWhen(
          loading: () => cubit.accommodation.value.isEmpty,
          refresh: () => false,
          orElse: () => true,
        ),
        builder: (context, state) {
          return cubit.state.maybeWhen(
            success: () {
              return ValueListenableBuilder(
                valueListenable: cubit.accommodation,
                builder: (_, snapshot, _) {
                  return ListView(
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                    children: [
                      _CountsHeaderWidget(),
                      SizedBox(height: 16),
                      snapshot.isNotEmpty
                          ? _GuestAccommodationContentWidget(items: snapshot)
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
                  onRetry: () =>
                      cubit.accommodationRefreshKey.currentState?.show(),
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
        final counts = snapshot.getAccommodation(context);

        return CountHeaderWidget(
          title: context.strings.totalGuests,
          total: snapshot.total.toString(),
          items: List.generate(counts.length, (index) {
            return CountData(count: counts[index].count, name: counts[index].groupName);
          }),
        );
      },
    );
  }
}

class _GuestAccommodationContentWidget extends StatelessWidget {
  const _GuestAccommodationContentWidget({required this.items});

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

        final status = AllocationStatus.fromString(item.groupName);

        return CollapsibleSectionWidget(
          title: status?.localizedValue(context) ?? context.strings.notSelected,
          count: item.count.toString(),
          selectionWidget: cubit.selection.value
              ? Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: CheckboxWidget(
                    value: item.isAccommodationSelected,
                    size: 20,
                    onChanged: (value) {
                      final t = item.toggleAccommodationSelection(value);
                      final items = [...this.items]..[index] = t;
                      cubit.accommodation.value = items;
                      cubit.onUpdateCounter();
                    },
                  ),
                )
              : SizedBox.shrink(),
          content: _AccommodationListWidget(
            items: item.accommodations,
            onTap: (value, i) {
              final accommodation = [...item.accommodations]..[i] = value;
              final t = item.copyWith(accommodations: accommodation);
              final items = [...this.items]..[index] = t;
              cubit.accommodation.value = items;
              cubit.onUpdateCounter();
            },
            onGuestTap: (value, index) {
              cubit.onGuestDetails(context, id: value.mainGuest?.id ?? value.id);
            },
          ),
        );
      },
    );
  }
}

class _AccommodationListWidget extends StatelessWidget {
  const _AccommodationListWidget({
    required this.items,
    required this.onTap,
    required this.onGuestTap,
  });

  final List<GuestAccommodation> items;
  final void Function(GuestAccommodation item, int index) onTap;
  final void Function(Guest item, int index) onGuestTap;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

    return ListView.separated(
      itemCount: items.length,
      shrinkWrap: true,
      padding: EdgeInsets.only(left: 16, top: items.isNotEmpty ? 10 : 0),
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (context, inex) {
        return Divider(height: 10, color: Colors.transparent);
      },
      itemBuilder: (context, index) {
        final item = items[index];

        if (item.accommodationName.isNotEmpty) {
          return CollapsibleWidget(
            title: (snapshot) {
              return _AccommodationInfoWidget(
                item: item,
                expanded: snapshot,
                onTap: (item) => onTap.call(item, index),
              );
            },
            content: _AccommodationContentWidget(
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
          return _AccommodationContentWidget(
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

class _AccommodationInfoWidget extends StatelessWidget {
  const _AccommodationInfoWidget({required this.item, required this.expanded, required this.onTap});

  final GuestAccommodation item;
  final bool expanded;
  final void Function(GuestAccommodation item) onTap;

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
                  item.accommodationName,
                  style: context.textStyles.textStyle14.copyWith(
                    fontWeight: FontWeight.w500,
                    height: 1,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '${item.accommodationAllocated}/${item.accommodationCapacity}',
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
            child: Icon(Icons.arrow_back_ios_new_rounded, size: 16, color: AppColors.cInputIcon),
          ),
        ],
      ),
    );
  }
}

class _AccommodationContentWidget extends StatelessWidget {
  const _AccommodationContentWidget({required this.items, required this.onTap});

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
            child: _AccommodationDetailWidget(
              item: items[index],
              onTap: (value) => onTap.call(value, index),
            ),
          );
        },
      ),
    );
  }
}

class _AccommodationDetailWidget extends StatelessWidget {
  const _AccommodationDetailWidget({required this.item, required this.onTap});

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
                          style: context.textStyles.textStyle12.copyWith(height: 1),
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

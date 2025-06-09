import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabGuestAccommodationWidget extends BaseTabContainerWidget {
  const TabGuestAccommodationWidget({super.key});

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
      key: cubit.accommodationRefreshKey,
      onRefresh: () => cubit.getGuests(refresh: true),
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
                  final counts = snapshot.reversed.toList();

                  return ListView(
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                    children: [
                      CountHeaderWidget(
                        title: context.strings.totalGuests,
                        items: List.generate(snapshot.length, (index) {
                          return CountData(
                            count: counts[index].count,
                            name: _getTitle(context, counts[index].groupName),
                          );
                        }),
                      ),
                      SizedBox(height: 16),
                      ListView.separated(
                        itemCount: snapshot.length,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        separatorBuilder: (_, __) => SizedBox(height: 16),
                        itemBuilder: (_, index) {
                          return CollapsibleSectionWidget(
                            title: _getTitle(
                              context,
                              snapshot[index].groupName,
                            ),
                            count: snapshot[index].count,
                            content: _AccommodationListWidget(
                              items: snapshot[index].accommodations,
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
        },
      ),
    );
  }
}

class _AccommodationListWidget extends StatelessWidget {
  const _AccommodationListWidget({required this.items, required this.onTap});

  final List<GuestAccommodation> items;
  final void Function(Guest item) onTap;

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
        if (items[index].accommodationName.isNotEmpty) {
          return CollapsibleWidget(
            title: (snapshot) {
              return _AccommodationInfoWidget(
                item: items[index],
                expanded: snapshot,
              );
            },
            content: _AccommodationContentWidget(
              items: items[index].guests,
              onTap: onTap,
            ),
          );
        } else {
          return _AccommodationContentWidget(
            items: items[index].guests,
            onTap: onTap,
          );
        }
      },
    );
  }
}

class _AccommodationInfoWidget extends StatelessWidget {
  const _AccommodationInfoWidget({required this.item, required this.expanded});

  final GuestAccommodation item;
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

class _AccommodationContentWidget extends StatelessWidget {
  const _AccommodationContentWidget({required this.items, required this.onTap});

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
            child: _AccommodationDetailWidget(item: items[index]),
          );
        },
      ),
    );
  }
}

class _AccommodationDetailWidget extends StatelessWidget {
  const _AccommodationDetailWidget({required this.item});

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
          ColoredLabelWidget(text: item.status?.localizedValue(context) ?? ''),
        ],
      ),
    );
  }
}

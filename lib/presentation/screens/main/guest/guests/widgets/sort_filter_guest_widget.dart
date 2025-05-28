import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class SortFilterGuestWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20),
        Text(
          context.strings.sortAndFilter,
          style: context.textStyles.textStyle24.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                _GuestSortByWidget(),
                SizedBox(height: 16),
                _GuestFilterWidget(),
                SizedBox(height: 16),
                _GuestTypeWidget(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _GuestSortByWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

    final List<String> guests = [
      "Sophie Weber",
      "Hannah Klein",
      "Anna Schmidt",
    ];

    return ValueListenableBuilder(
      valueListenable: cubit.sortByValue,
      builder: (context, snapshot, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.strings.sortBy,
              style: context.textStyles.textStyle14.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 10),
            CustomDropdownButton2<String>(
              value: snapshot,
              dropdownItems: guests,
              hint: context.strings.newestGuestsAdded,
              onChanged: (value) => cubit.sortByValue.value = value,
              itemBuilder: (item, index) {
                return Row(
                  children: [
                    Text(
                      item,
                      style: context.textStyles.textStyle16.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AppColors.cTextLight,
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        );
      },
    );
  }
}

class _GuestFilterWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

    final tabs = [
      context.strings.notInvited,
      context.strings.invited,
      context.strings.attending,
      context.strings.declined,
    ];

    return ValueListenableBuilder(
      valueListenable: cubit.filterValue,
      builder: (context, snapshot, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.strings.filter,
              style: context.textStyles.textStyle14.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 10),
            GuestTabsWidget(
              selected: snapshot,
              tabs: tabs,
              onTabSelected: (value, index) => cubit.filterValue.value = value,
            ),
          ],
        );
      },
    );
  }
}

class _GuestTypeWidget extends StatelessWidget {
  const _GuestTypeWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.guestType,
      builder: (context, snapshot, _) {
        return GuestTabsWidget(
          selected: snapshot,
          tabs: [
            context.strings.adult,
            context.strings.child,
            context.strings.baby,
          ],
          onTabSelected: (value, index) => cubit.guestType.value = value,
        );
      },
    );
  }
}

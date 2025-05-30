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

class _GuestSortByWidget extends StatefulWidget {
  @override
  State<_GuestSortByWidget> createState() => _GuestSortByWidgetState();
}

class _GuestSortByWidgetState extends State<_GuestSortByWidget> {
  final sortByValue = ValueNotifier<String?>(null);

  @override
  Widget build(BuildContext context) {
    final List<String> guests = [
      "Sophie Weber",
      "Hannah Klein",
      "Anna Schmidt",
    ];

    return ValueListenableBuilder(
      valueListenable: sortByValue,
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
            CustomFormDropdownButton2<String>(
              value: snapshot,
              dropdownItems: guests,
              hint: context.strings.newestGuestsAdded,
              onChanged: (value) => sortByValue.value = value,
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

class _GuestFilterWidget extends StatefulWidget {
  @override
  State<_GuestFilterWidget> createState() => _GuestFilterWidgetState();
}

class _GuestFilterWidgetState extends State<_GuestFilterWidget> {
  final filterValue = ValueNotifier<String?>(null);

  @override
  Widget build(BuildContext context) {
    final tabs = [
      context.strings.notInvited,
      context.strings.invited,
      context.strings.attending,
      context.strings.declined,
    ];

    return ValueListenableBuilder(
      valueListenable: filterValue,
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
              onTabSelected: (value, index) => filterValue.value = value,
            ),
          ],
        );
      },
    );
  }
}

class _GuestTypeWidget extends StatefulWidget {
  const _GuestTypeWidget();

  @override
  State<_GuestTypeWidget> createState() => _GuestTypeWidgetState();
}

class _GuestTypeWidgetState extends State<_GuestTypeWidget> {
  final guestType = ValueNotifier<String?>(null);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: guestType,
      builder: (context, snapshot, _) {
        return GuestTabsWidget(
          selected: snapshot,
          tabs: [
            context.strings.adult,
            context.strings.child,
            context.strings.baby,
          ],
          onTabSelected: (value, index) => guestType.value = value,
        );
      },
    );
  }
}

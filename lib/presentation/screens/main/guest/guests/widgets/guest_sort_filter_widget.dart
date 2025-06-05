import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestSortFilterWidget extends StatefulWidget {
  @override
  State<GuestSortFilterWidget> createState() => _GuestSortFilterWidgetState();
}

class _GuestSortFilterWidgetState extends State<GuestSortFilterWidget> {
  final sortByValue = ValueNotifier<String?>(null);
  final status = ValueNotifier<Status?>(null);
  final ageRange = ValueNotifier(const RangeValues(0, 100));
  final ageGroup = ValueNotifier<AgeGroup?>(null);
  final gender = ValueNotifier<Gender?>(null);
  final table = ValueNotifier<DropDown?>(null);
  final menu = ValueNotifier<DropDown?>(null);
  final relationship = ValueNotifier<DropDown?>(null);
  final accommodation = ValueNotifier<DropDown?>(null);
  final tags = ValueNotifier<List<DropDown>>([]);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 20),
          Text(
            context.strings.sortAndFilter,
            style: context.textStyles.textStyle24.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _GuestSortByWidget(notifier: sortByValue),
                  SizedBox(height: 10),
                  _StatusFilterWidget(notifier: status),
                  SizedBox(height: 10),
                  _AgeRangeWidget(valueNotifier: ageRange),
                  SizedBox(height: 16),
                  _AgeGroupFilterWidget(notifier: ageGroup),
                  SizedBox(height: 10),
                  GenderSelector(gender: gender),
                  SizedBox(height: 10),
                  GuestTablesWidget(table: table),
                  SizedBox(height: 10),
                  GuestMenusWidget(menu: menu),
                  SizedBox(height: 10),
                  GuestRelationshipsWidget(notifier: relationship),
                  SizedBox(height: 10),
                  GuestAccommodationsWidget(notifier: accommodation),
                  SizedBox(height: 10),
                  TagsWidget(
                    borderColor: AppColors.bluePrimary,
                    foregroundColor: AppColors.cTextBlue,
                    tags: tags,
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: ButtonWidget.outline(
                          text: context.strings.reset,
                          autoResize: false,
                          onPressed: () => context.pop(),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: ButtonWidget.elevated(
                          text: context.strings.apply,
                          autoResize: false,
                          onPressed: () => context.pop(),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GuestSortByWidget extends StatelessWidget {
  const _GuestSortByWidget({required this.notifier});

  final ValueNotifier<String?> notifier;

  @override
  Widget build(BuildContext context) {
    final List<String> guests = [
      "Sophie Weber",
      "Hannah Klein",
      "Anna Schmidt",
    ];

    return ValueListenableBuilder(
      valueListenable: notifier,
      builder: (context, snapshot, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.strings.sortBy,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 10),
            CustomFormDropdownButton2<String>(
              value: snapshot,
              dropdownItems: guests,
              hint: context.strings.newestGuestsAdded,
              onChanged: (value) => notifier.value = value,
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

class _StatusFilterWidget extends StatelessWidget {
  const _StatusFilterWidget({required this.notifier});

  final ValueNotifier<Status?> notifier;

  @override
  Widget build(BuildContext context) {
    final tabs = [
      context.strings.toInvite,
      context.strings.invited,
      context.strings.declined,
      context.strings.attending,
    ];

    return ValueListenableBuilder(
      valueListenable: notifier,
      builder: (context, snapshot, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.strings.filter,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 10),
            GuestTabsWidget(
              selected: snapshot?.whenOr(
                toInvite: () => context.strings.toInvite,
                invited: () => context.strings.invited,
                declined: () => context.strings.declined,
                attending: () => context.strings.attending,
                orElse: () => null,
              ),
              tabs: tabs,
              validator: (value) => context.validator.validateEmptyField(
                value,
                context.strings.erInvitationStatusEmpty,
              ),
              onTabSelected: (value, index) {
                notifier.value = Status.values[index];
              },
            ),
          ],
        );
      },
    );
  }
}

class _AgeRangeWidget extends StatelessWidget {
  const _AgeRangeWidget({required this.valueNotifier});

  final ValueNotifier<RangeValues> valueNotifier;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: valueNotifier,
      builder: (context, snapshot, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.strings.age,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 3.5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('0', style: context.textStyles.textStyle12),
                  Text(
                    '${context.strings.age}: ${snapshot.start.round()} - ${snapshot.end >= 100 ? '100+' : snapshot.end.round()}',
                    style: context.textStyles.textStyle12.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text('100+', style: context.textStyles.textStyle12),
                ],
              ),
            ),
            SizedBox(height: 10),
            RangeSlider(
              values: valueNotifier.value,
              min: 0,
              max: 100,
              divisions: 100,
              labels: RangeLabels(
                snapshot.start.round().toString(),
                snapshot.end >= 100 ? '100+' : snapshot.end.round().toString(),
              ),
              onChanged: (RangeValues values) {
                valueNotifier.value = values;
              },
            ),
          ],
        );
      },
    );
  }
}

class _AgeGroupFilterWidget extends StatelessWidget {
  const _AgeGroupFilterWidget({required this.notifier});

  final ValueNotifier<AgeGroup?> notifier;

  @override
  Widget build(BuildContext context) {
    final tabs = [
      context.strings.adult,
      context.strings.child,
      context.strings.baby,
    ];

    return ValueListenableBuilder(
      valueListenable: notifier,
      builder: (context, snapshot, _) {
        return GuestTabsWidget(
          selected: snapshot?.when(
            adult: () => context.strings.adult,
            child: () => context.strings.child,
            baby: () => context.strings.baby,
          ),
          tabs: tabs,
          onTabSelected: (value, index) {
            notifier.value = AgeGroup.values[index];
          },
        );
      },
    );
  }
}

/*class _GenderFilterWidget extends StatelessWidget {
  const _GenderFilterWidget({required this.notifier});

  final ValueNotifier<Gender?> notifier;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: notifier,
      builder: (context, snapshot, _) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.cDivider,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.cDivider),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: _GuestMaleWidget(
                  checked: snapshot == Gender.male,
                  onTap: (value) => enabled ? gender.value = value : null,
                ),
              ),
              SizedBox(width: 1),
              Expanded(
                child: _GuestFemaleWidget(
                  checked: snapshot == Gender.female,
                  onTap: (value) => enabled ? gender.value = value : null,
                ),
              ),
              SizedBox(width: 1),
              Expanded(
                child: _GuestOtherWidget(
                  checked: snapshot == Gender.trans,
                  onTap: (value) => enabled ? gender.value = value : null,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  }
}*/

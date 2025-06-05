import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class FilterData {
  final DropDown? sortBy;
  final Status? status;
  final RangeValues? ageRange;
  final AgeGroup? ageGroup;
  final Gender? gender;
  final DropDown? table;
  final DropDown? menu;
  final DropDown? relationship;
  final DropDown? accommodation;
  final List<DropDown> tags;

  const FilterData({
    this.sortBy,
    this.status,
    this.ageRange,
    this.ageGroup,
    this.gender,
    this.table,
    this.menu,
    this.relationship,
    this.accommodation,
    this.tags = const [],
  });

  bool get filtered {
    return sortBy != null ||
        status != null ||
        ageGroup != null ||
        gender != null ||
        table != null ||
        menu != null ||
        relationship != null ||
        accommodation != null ||
        tags.isNotEmpty ||
        ageRange != null;
  }

  FilterData copyWith({
    DropDown? sortBy,
    bool forceSortBy = false,
    Status? status,
    bool forceStatus = false,
    RangeValues? ageRange,
    bool forceAgeRange = false,
    AgeGroup? ageGroup,
    bool forceAgeGroup = false,
    Gender? gender,
    bool forceGender = false,
    DropDown? table,
    bool forceTable = false,
    DropDown? menu,
    bool forceMenu = false,
    DropDown? relationship,
    bool forceRelationship = false,
    DropDown? accommodation,
    bool forceAccommodation = false,
    List<DropDown>? tags,
    bool forceTags = false,
  }) {
    return FilterData(
      sortBy: forceSortBy ? sortBy : sortBy ?? this.sortBy,
      status: forceStatus ? status : status ?? this.status,
      ageRange: forceAgeRange ? ageRange : ageRange ?? this.ageRange,
      ageGroup: forceAgeGroup ? ageGroup : ageGroup ?? this.ageGroup,
      gender: forceGender ? gender : gender ?? this.gender,
      table: forceTable ? table : table ?? this.table,
      menu: forceMenu ? menu : menu ?? this.menu,
      relationship: forceRelationship
          ? relationship
          : relationship ?? this.relationship,
      accommodation: forceAccommodation
          ? accommodation
          : accommodation ?? this.accommodation,
      tags: forceTags ? tags ?? const [] : tags ?? this.tags,
    );
  }
}

class GuestSortFilterWidget extends StatefulWidget {
  const GuestSortFilterWidget({required this.data});

  final FilterData data;

  @override
  State<GuestSortFilterWidget> createState() => _GuestSortFilterWidgetState();
}

class _GuestSortFilterWidgetState extends State<GuestSortFilterWidget> {
  final sortBy = ValueNotifier<DropDown?>(null);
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
  void initState() {
    super.initState();
    sortBy.value = widget.data.sortBy;
    status.value = widget.data.status;
    ageRange.value = widget.data.ageRange ?? RangeValues(0, 100);
    ageGroup.value = widget.data.ageGroup;
    gender.value = widget.data.gender;
    table.value = widget.data.table;
    menu.value = widget.data.menu;
    relationship.value = widget.data.relationship;
    accommodation.value = widget.data.accommodation;
    tags.value = widget.data.tags;
  }

  void _onResetFilter() {
    sortBy.value = null;
    status.value = null;
    ageRange.value = const RangeValues(0, 100);
    ageGroup.value = null;
    gender.value = null;
    table.value = null;
    menu.value = null;
    relationship.value = null;
    accommodation.value = null;
    tags.value = [];
  }

  void onApplyFilter(BuildContext context) {
    final data = FilterData(
      sortBy: sortBy.value,
      status: status.value,
      ageRange: ageRange.value,
      ageGroup: ageGroup.value,
      gender: gender.value,
      table: table.value,
      menu: menu.value,
      relationship: relationship.value,
      accommodation: accommodation.value,
      tags: tags.value,
    );

    context.pop(data);
  }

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
                  _GuestSortByWidget(notifier: sortBy),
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
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          Row(
            children: [
              SizedBox(width: 20),
              Expanded(
                child: ButtonWidget.outline(
                  text: context.strings.reset,
                  autoResize: false,
                  onPressed: () => _onResetFilter(),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: ButtonWidget.elevated(
                  text: context.strings.apply,
                  autoResize: false,
                  onPressed: () => onApplyFilter(context),
                ),
              ),
              SizedBox(width: 20),
            ],
          ),
        ],
      ),
    );
  }
}

class _GuestSortByWidget extends StatelessWidget {
  const _GuestSortByWidget({required this.notifier});

  final ValueNotifier<DropDown?> notifier;

  @override
  Widget build(BuildContext context) {
    final List<DropDown> guests = [
      DropDown(id: '1', name: 'Sophie Weber'),
      DropDown(id: '2', name: 'Hannah Klein'),
      DropDown(id: '3', name: 'Anna Schmidt'),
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
            CustomFormDropdownButton2<DropDown>(
              value: snapshot,
              dropdownItems: guests,
              hint: context.strings.newestGuestsAdded,
              onChanged: (value) => notifier.value = value,
              itemBuilder: (item, index) {
                return Row(
                  children: [
                    Text(item.name, style: context.textStyles.textStyle16),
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

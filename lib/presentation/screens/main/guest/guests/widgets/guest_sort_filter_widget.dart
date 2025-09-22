import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestSortFilterWidget extends StatefulWidget {
  const GuestSortFilterWidget({required this.data});

  final GuestFilterData data;

  @override
  State<GuestSortFilterWidget> createState() => _GuestSortFilterWidgetState();
}

class _GuestSortFilterWidgetState extends State<GuestSortFilterWidget> {
  final sortBy = ValueNotifier<DropDown?>(null);
  final status = ValueNotifier<Status?>(null);
  final ageRange = ValueNotifier(Constants.age);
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
    ageRange.value = widget.data.age;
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
    ageRange.value = Constants.age;
    ageGroup.value = null;
    gender.value = null;
    table.value = null;
    menu.value = null;
    relationship.value = null;
    accommodation.value = null;
    tags.value = [];
  }

  void onApplyFilter(BuildContext context) {
    final data = GuestFilterData(
      sortBy: sortBy.value,
      status: status.value,
      age: ageRange.value,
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
                crossAxisAlignment: CrossAxisAlignment.start,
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
                  GuestTablesWidget(
                    table: table,
                    editable: false,
                    deselectable: true,
                  ),
                  SizedBox(height: 10),
                  GuestMenusWidget(
                    menu: menu,
                    editable: false,
                    deselectable: true,
                  ),
                  SizedBox(height: 10),
                  GuestRelationshipsWidget(
                    notifier: relationship,
                    editable: false,
                    deselectable: true,
                  ),
                  SizedBox(height: 10),
                  GuestAccommodationsWidget(
                    notifier: accommodation,
                    editable: false,
                    deselectable: true,
                  ),
                  SizedBox(height: 10),
                  _TagsFilterWidget(notifier: tags),
                  SizedBox(height: 10),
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
          SizedBox(height: 20),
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
      DropDown(id: '1', name: context.strings.sortNewestFirst),
      DropDown(id: '2', name: context.strings.sortOldestFirst),
      DropDown(id: '3', name: context.strings.sortNameAToZ),
      DropDown(id: '4', name: context.strings.sortNameZToA),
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
              hint: context.strings.sortByHint,
              onChanged: (value) {
                if (snapshot == value) {
                  notifier.value = null;
                } else {
                  notifier.value = value;
                }
              },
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
    final segments = [
      SegmentData(title: context.strings.toInvite),
      SegmentData(title: context.strings.invited),
      SegmentData(title: context.strings.declined),
      SegmentData(title: context.strings.attending),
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
            SegmentButtonsWidget(
              selected: snapshot?.whenOr(
                toInvite: () => segments[0],
                invited: () => segments[1],
                declined: () => segments[2],
                attending: () => segments[3],
                orElse: () => null,
              ),
              segments: segments,
              validator: (value) => context.validator.validateEmptyField(
                value,
                context.strings.erInvitationStatusEmpty,
              ),
              onTabSelected: (value, index) {
                if (snapshot == Status.values[index]) {
                  notifier.value = null;
                } else {
                  notifier.value = Status.values[index];
                }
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

  final ValueNotifier<Range> valueNotifier;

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
                    '${context.strings.age}: ${snapshot.min} - ${snapshot.max >= 100 ? '100+' : snapshot.max}',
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
              values: RangeValues(
                snapshot.min.toDouble(),
                snapshot.max.toDouble(),
              ),
              min: 0,
              max: 100,
              divisions: 100,
              onChanged: (RangeValues values) {
                valueNotifier.value = Range(
                  min: values.start.toInt(),
                  max: values.end.toInt(),
                );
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
    final segments = [
      SegmentData(title: context.strings.adult),
      SegmentData(title: context.strings.child),
      SegmentData(title: context.strings.baby),
    ];

    return ValueListenableBuilder(
      valueListenable: notifier,
      builder: (context, snapshot, _) {
        return SegmentButtonsWidget(
          selected: snapshot?.when(
            adult: () => segments[0],
            child: () => segments[1],
            baby: () => segments[2],
          ),
          segments: segments,
          onTabSelected: (value, index) {
            if (snapshot == AgeGroup.values[index]) {
              notifier.value = null;
            } else {
              notifier.value = AgeGroup.values[index];
            }
          },
        );
      },
    );
  }
}

class _TagsFilterWidget extends StatelessWidget {
  const _TagsFilterWidget({required this.notifier});

  final ValueNotifier<List<DropDown>> notifier;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          context.strings.tags,
          style: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 6),
        ValueListenableBuilder(
          valueListenable: notifier,
          builder: (context, snapshot, _) {
            return TagsBuilderWidget(
              selected: snapshot,
              onTap: (value) {
                if (snapshot.contains(value)) {
                  notifier.value = [...snapshot]..remove(value);
                } else {
                  notifier.value = [...snapshot, value];
                }
              },
            );
          },
        ),
      ],
    );
  }
}

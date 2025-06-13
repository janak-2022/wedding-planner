import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestCompanionWidget extends StatelessWidget {
  const GuestCompanionWidget({
    super.key,
    required this.firstname,
    required this.lastname,
    required this.status,
    required this.details,
    required this.age,
    required this.gender,
    required this.ageGroup,
    required this.table,
    required this.menu,
    required this.event,
    required this.tags,
    this.expandable = true,
  });

  final TextEditingController firstname;
  final TextEditingController lastname;
  final ValueNotifier<Status?> status;
  final ValueNotifier<bool> details;
  final TextEditingController age;
  final ValueNotifier<Gender?> gender;
  final ValueNotifier<AgeGroup?> ageGroup;
  final ValueNotifier<DropDown?> table;
  final ValueNotifier<DropDown?> menu;
  final ValueNotifier<DropDown?> event;
  final ValueNotifier<List<DropDown>> tags;
  final bool expandable;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _GuestNameWidget(firstname: firstname, lastname: lastname),
        SizedBox(height: 10),
        _GuestInvitationTabsWidget(status: status),
        SizedBox(height: 10),
        _GuestDetailsWidget(
          details: details,
          age: age,
          gender: gender,
          ageGroup: ageGroup,
          table: table,
          menu: menu,
          event: event,
          tags: tags,
          expandable: expandable,
        ),
      ],
    );
  }
}

class _GuestNameWidget extends StatelessWidget {
  const _GuestNameWidget({required this.firstname, required this.lastname});

  final TextEditingController firstname;
  final TextEditingController lastname;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: InputTextWidget(
            controller: firstname,
            hintText: context.strings.firstName,
            textInputAction: TextInputAction.next,
            autoValidateMode: AutovalidateMode.onUserInteraction,
            validator: (value) => context.validator.validateEmptyField(
              value,
              context.strings.erFirsNameEmpty,
            ),
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: InputTextWidget(
            controller: lastname,
            hintText: context.strings.lastName,
            textInputAction: TextInputAction.next,
            autoValidateMode: AutovalidateMode.onUserInteraction,
            validator: (value) => context.validator.validateEmptyField(
              value,
              context.strings.erLastNameEmpty,
            ),
          ),
        ),
      ],
    );
  }
}

class _GuestInvitationTabsWidget extends StatelessWidget {
  const _GuestInvitationTabsWidget({required this.status});

  final ValueNotifier<Status?> status;

  @override
  Widget build(BuildContext context) {
    final segments = [
      SegmentData(title: context.strings.toInvite),
      SegmentData(title: context.strings.invited),
      SegmentData(title: context.strings.declined),
      SegmentData(title: context.strings.attending),
    ];

    return ValueListenableBuilder(
      valueListenable: status,
      builder: (context, snapshot, _) {
        return SegmentButtonsWidget(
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
            status.value = Status.values[index];
          },
        );
      },
    );
  }
}

class _GuestDetailsWidget extends StatelessWidget {
  const _GuestDetailsWidget({
    required this.details,
    required this.age,
    required this.gender,
    required this.ageGroup,
    required this.table,
    required this.menu,
    required this.event,
    required this.tags,
    this.expandable = true,
  });

  final bool expandable;
  final ValueNotifier<bool> details;
  final TextEditingController age;
  final ValueNotifier<Gender?> gender;
  final ValueNotifier<AgeGroup?> ageGroup;
  final ValueNotifier<DropDown?> table;
  final ValueNotifier<DropDown?> menu;
  final ValueNotifier<DropDown?> event;
  final ValueNotifier<List<DropDown>> tags;

  @override
  Widget build(BuildContext context) {
    return expandable
        ? ValueListenableBuilder(
            valueListenable: details,
            builder: (context, snapshot, _) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextButton(
                    onPressed: () =>
                        expandable ? details.value = !snapshot : null,
                    style: TextButton.styleFrom(
                      foregroundColor: Theme.of(context).primaryColorDark,
                      textStyle: context.textStyles.textStyle16.copyWith(
                        color: Theme.of(context).primaryColorDark,
                        fontWeight: FontWeight.w700,
                      ),
                      iconSize: 26,
                      padding: EdgeInsets.symmetric(vertical: 5),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          snapshot
                              ? context.strings.less
                              : context.strings.more,
                        ),
                        Spacer(),
                        Icon(
                          snapshot ? Icons.expand_less : Icons.expand_more,
                          size: 26,
                        ),
                      ],
                    ),
                  ),
                  ...snapshot
                      ? [
                          GuestAgeGenderWidget(age: age, gender: gender),
                          SizedBox(height: 10),
                          _GuestTypeWidget(ageGroup: ageGroup),
                          SizedBox(height: 10),
                          GuestTablesWidget(table: table),
                          SizedBox(height: 10),
                          GuestMenusWidget(menu: menu),
                          SizedBox(height: 10),
                          GuestEventWidget(event: event),
                          SizedBox(height: 10),
                          TagsWidget(tags: tags),
                          SizedBox(height: 10),
                        ]
                      : [],
                ],
              );
            },
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GuestAgeGenderWidget(age: age, gender: gender),
              SizedBox(height: 10),
              _GuestTypeWidget(ageGroup: ageGroup),
              SizedBox(height: 10),
              GuestTablesWidget(table: table),
              SizedBox(height: 10),
              GuestMenusWidget(menu: menu),
              SizedBox(height: 10),
              GuestEventWidget(event: event),
              SizedBox(height: 10),
              TagsWidget(tags: tags),
              SizedBox(height: 10),
            ],
          );
  }
}

class _GuestTypeWidget extends StatelessWidget {
  const _GuestTypeWidget({required this.ageGroup});

  final ValueNotifier<AgeGroup?> ageGroup;

  @override
  Widget build(BuildContext context) {
    final segments = [
      SegmentData(title: context.strings.adult),
      SegmentData(title: context.strings.child),
      SegmentData(title: context.strings.baby),
    ];

    return ValueListenableBuilder(
      valueListenable: ageGroup,
      builder: (context, snapshot, _) {
        return SegmentButtonsWidget(
          selected: snapshot?.when(
            adult: () => segments[0],
            child: () => segments[1],
            baby: () => segments[2],
          ),
          segments: segments,
          onTabSelected: (value, index) {
            ageGroup.value = AgeGroup.values[index];
          },
        );
      },
    );
  }
}

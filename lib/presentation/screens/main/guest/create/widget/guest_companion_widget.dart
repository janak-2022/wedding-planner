import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestCompanionWidget extends StatelessWidget {
  const GuestCompanionWidget({
    super.key,
    required this.firstname,
    required this.lastname,
    required this.age,
    required this.status,
    required this.gender,
    required this.ageGroup,
    required this.table,
    required this.menu,
    required this.event,
  });

  final TextEditingController firstname;
  final TextEditingController lastname;
  final TextEditingController age;
  final ValueNotifier<Status> status;
  final ValueNotifier<Gender> gender;
  final ValueNotifier<AgeGroup> ageGroup;
  final ValueNotifier<DropDown?> table;
  final ValueNotifier<DropDown?> menu;
  final ValueNotifier<DropDown?> event;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _GuestNameWidget(firstname: firstname, lastname: lastname),
        SizedBox(height: 16),
        _GuestInvitationTabsWidget(status: status),
        SizedBox(height: 16),
        _GuestDetailsWidget(
          age: age,
          gender: gender,
          ageGroup: ageGroup,
          table: table,
          menu: menu,
          event: event,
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
      children: [
        Expanded(
          child: InputTextWidget(
            controller: firstname,
            hintText: context.strings.firstName,
            autoValidateMode: AutovalidateMode.onUserInteraction,
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: InputTextWidget(
            controller: lastname,
            hintText: context.strings.lastName,
            autoValidateMode: AutovalidateMode.onUserInteraction,
          ),
        ),
      ],
    );
  }
}

class _GuestInvitationTabsWidget extends StatelessWidget {
  const _GuestInvitationTabsWidget({required this.status});

  final ValueNotifier<Status> status;

  @override
  Widget build(BuildContext context) {
    final tabs = [
      context.strings.toInvite,
      context.strings.invited,
      context.strings.declined,
      context.strings.attending,
    ];

    return ValueListenableBuilder(
      valueListenable: status,
      builder: (context, snapshot, _) {
        return GuestTabsWidget(
          selected: snapshot.maybeWhen(
            toInvite: () => context.strings.toInvite,
            invited: () => context.strings.invited,
            declined: () => context.strings.declined,
            accepted: () => context.strings.attending,
            orElse: () => null,
          ),
          tabs: tabs,
          onTabSelected: (value, index) {
            status.value = Status.values[index];
          },
        );
      },
    );
  }
}

class _GuestDetailsWidget extends StatefulWidget {
  const _GuestDetailsWidget({
    required this.age,
    required this.gender,
    required this.ageGroup,
    required this.table,
    required this.menu,
    required this.event,
  });

  final TextEditingController age;
  final ValueNotifier<Gender> gender;
  final ValueNotifier<AgeGroup> ageGroup;
  final ValueNotifier<DropDown?> table;
  final ValueNotifier<DropDown?> menu;
  final ValueNotifier<DropDown?> event;

  @override
  State<_GuestDetailsWidget> createState() => _GuestDetailsWidgetState();
}

class _GuestDetailsWidgetState extends State<_GuestDetailsWidget> {
  final guestDetails = ValueNotifier(false);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: guestDetails,
      builder: (context, snapshot, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextButton(
              onPressed: () => guestDetails.value = !snapshot,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.cTextBlue,
                textStyle: context.textStyles.textStyle16.copyWith(
                  color: AppColors.cTextBlue,
                  fontWeight: FontWeight.w700,
                ),
                iconSize: 26,
                padding: EdgeInsets.symmetric(vertical: 5),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(snapshot ? context.strings.less : context.strings.more),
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
                    GuestAgeGenderWidget(
                      age: widget.age,
                      gender: widget.gender,
                    ),
                    SizedBox(height: 16),
                    _GuestTypeWidget(ageGroup: widget.ageGroup),
                    SizedBox(height: 16),
                    GuestTablesWidget(table: widget.table),
                    SizedBox(height: 16),
                    GuestMenusWidget(menu: widget.menu),
                    SizedBox(height: 16),
                    GuestEventWidget(event: widget.event),
                    SizedBox(height: 16),
                    TagsWidget(
                      borderColor: AppColors.bluePrimary,
                      foregroundColor: AppColors.cTextBlue,
                    ),
                  ]
                : [],
          ],
        );
      },
    );
  }
}

class _GuestTypeWidget extends StatelessWidget {
  const _GuestTypeWidget({required this.ageGroup});

  final ValueNotifier<AgeGroup> ageGroup;

  @override
  Widget build(BuildContext context) {
    final tabs = [
      context.strings.adult,
      context.strings.child,
      context.strings.baby,
    ];

    return ValueListenableBuilder(
      valueListenable: ageGroup,
      builder: (context, snapshot, _) {
        return GuestTabsWidget(
          selected: snapshot.when(
            adult: () => context.strings.adult,
            child: () => context.strings.child,
            baby: () => context.strings.baby,
            none: () => null,
          ),
          tabs: tabs,
          onTabSelected: (value, index) {
            ageGroup.value = AgeGroup.values[index];
          },
        );
      },
    );
  }
}

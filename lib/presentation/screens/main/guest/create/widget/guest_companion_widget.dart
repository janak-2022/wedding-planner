import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestCompanionWidget extends StatelessWidget {
  const GuestCompanionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _GuestNameWidget(),
        SizedBox(height: 16),
        _GuestInvitationTabsWidget(),
        SizedBox(height: 16),
        _GuestDetailsWidget(),
      ],
    );
  }
}

class _GuestNameWidget extends StatelessWidget {
  const _GuestNameWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return Row(
      children: [
        Expanded(
          child: InputTextWidget(
            controller: cubit.firstname,
            hintText: context.strings.firstName,
            autoValidateMode: AutovalidateMode.onUserInteraction,
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: InputTextWidget(
            controller: cubit.lastname,
            hintText: context.strings.lastName,
            autoValidateMode: AutovalidateMode.onUserInteraction,
          ),
        ),
      ],
    );
  }
}

class _GuestInvitationTabsWidget extends StatelessWidget {
  const _GuestInvitationTabsWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    final tabs = [
      context.strings.toInvite,
      context.strings.invited,
      context.strings.declined,
      context.strings.attending,
    ];

    return ValueListenableBuilder(
      valueListenable: cubit.status,
      builder: (context, snapshot, _) {
        return GuestTabsWidget(
          selected: snapshot,
          tabs: tabs,
          onTabSelected: (value, index) => cubit.status.value = value,
        );
      },
    );
  }
}

class _GuestDetailsWidget extends StatelessWidget {
  const _GuestDetailsWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.guestDetails,
      builder: (context, snapshot, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextButton(
              onPressed: () => cubit.guestDetails.value = !snapshot,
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
                    GuestAgeGenderWidget(),
                    SizedBox(height: 16),
                    _GuestTypeWidget(),
                    SizedBox(height: 16),
                    GuestTablesWidget(),
                    SizedBox(height: 16),
                    GuestMenusWidget(),
                    SizedBox(height: 16),
                    GuestEventWidget(),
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
  const _GuestTypeWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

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

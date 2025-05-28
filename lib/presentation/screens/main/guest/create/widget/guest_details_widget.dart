import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestDetailsWidget extends StatelessWidget {
  const GuestDetailsWidget();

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
                    SizedBox(height: 10),
                    _GuestTypeWidget(),
                    SizedBox(height: 10),
                    GuestTablesWidget(),
                    SizedBox(height: 10),
                    GuestMenusWidget(),
                    SizedBox(height: 10),
                    GuestEventWidget(),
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

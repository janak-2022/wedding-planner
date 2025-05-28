import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestInvitationTabsWidget extends StatelessWidget {
  const GuestInvitationTabsWidget({super.key});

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

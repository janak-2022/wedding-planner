import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:perfect_wedding_planner/index.dart';

class MonthPickerBuilder extends StatelessWidget {
  const MonthPickerBuilder({
    super.key,
    required this.selected,
    required this.onDateChange,
  });

  final DateTime selected;
  final ValueChanged<DateTime> onDateChange;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.cDivider),
        borderRadius: BorderRadius.circular(20),
      ),
      child: TextButton.icon(
        iconAlignment: IconAlignment.end,
        style: TextButton.styleFrom(
          iconSize: 16,
          iconColor: AppColors.cTextLight,
          foregroundColor: AppColors.cTextLight,
          padding: EdgeInsets.fromLTRB(14, 4, 10, 4),
        ),
        label: Text(selected.toMMMYy(), style: context.textStyles.textStyle12),
        icon: Transform.rotate(
          angle: -math.pi / 2,
          child: Icon(Icons.arrow_back_ios_new_rounded),
        ),
        onPressed: () => _showMonthPickerDialog(context),
      ),
    );
  }

  Future<void> _showMonthPickerDialog(BuildContext context) async {
    final date = await showMonthPickerDialog(context, selected: selected);

    if (date != null) {
      onDateChange(date);
    }
  }
}

Future<DateTime?> showMonthPickerDialog(
  BuildContext context, {
  DateTime? selected,
}) async {
  return showMonthPicker(
    context: context,
    initialDate: selected ?? DateTime.now(),
    monthPickerDialogSettings: MonthPickerDialogSettings(
      headerSettings: PickerHeaderSettings(
        headerBackgroundColor: Theme.of(context).primaryColor,
        headerPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        headerIconsColor: Colors.white,
        headerCurrentPageTextStyle: context.textStyles.textStyle16.copyWith(
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        headerSelectedIntervalTextStyle: context.textStyles.textStyle16
            .copyWith(fontWeight: FontWeight.w600, color: Colors.white),
      ),
      dialogSettings: PickerDialogSettings(
        locale: context.read<LocaleCubit>().locale,
        dialogRoundedCornersRadius: 10,
        dialogBackgroundColor: Colors.white,
        insetPadding: EdgeInsets.zero,
      ),
      actionBarSettings: PickerActionBarSettings(
        actionBarPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 30),
        buttonSpacing: 30,
      ),
      dateButtonsSettings: PickerDateButtonsSettings(
        monthTextStyle: context.textStyles.textStyle16.copyWith(
          fontWeight: FontWeight.w600,
        ),
        yearTextStyle: context.textStyles.textStyle16.copyWith(
          fontWeight: FontWeight.w600,
        ),
        selectedDateRadius: 14,
        selectedMonthBackgroundColor: Theme.of(context).primaryColor,
      ),
    ),
  );
}

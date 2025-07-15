import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:perfect_wedding_planner/index.dart';

class YearPickerWidget extends StatelessWidget {
  const YearPickerWidget({
    super.key,
    this.selected,
    required this.onYearChange,
  });

  final int? selected;
  final ValueChanged<int> onYearChange;

  @override
  Widget build(BuildContext context) {
    return InputTextWidget(
      controller: TextEditingController(text: selected?.toString() ?? ''),
      hintText: context.strings.year,
      prefixIcon: SvgPicture.asset(AppIcons.icYear),
      suffixIcon: Transform.rotate(
        angle: -math.pi / 2,
        child: Icon(Icons.arrow_back_ios_new_rounded, size: 18),
      ),
      onTap: () => _showYearPickerDialog(context),
    );
  }

  Future<void> _showYearPickerDialog(BuildContext context) async {
    final date = await showYearPickerDialog(context, selected: selected);

    if (date != null) {
      onYearChange(date);
    }
  }
}

Future<int?> showYearPickerDialog(BuildContext context, {int? selected}) async {
  return showYearPicker(
    context: context,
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
        locale: context.read<LocaleCubit>().state,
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

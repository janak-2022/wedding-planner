import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/core/index.dart';

import 'input_text_widget.dart';

class DatePickerWidget extends StatelessWidget {
  const DatePickerWidget({
    super.key,
    this.selected,
    this.validator,
    this.enabled = true,
    this.enablePastDates = false,
    required this.hintText,
    required this.onDateChange,
  });

  final bool enabled;
  final String hintText;
  final DateTime? selected;
  final bool enablePastDates;
  final FormFieldValidator<String>? validator;
  final ValueChanged<DateTime> onDateChange;

  @override
  Widget build(BuildContext context) {
    return InputTextWidget(
      controller: TextEditingController(text: selected?.todMMMYyyy() ?? ''),
      hintText: hintText,
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.done,
      enabled: enabled,
      suffixIcon: Padding(
        padding: EdgeInsets.all(16),
        child: SvgPicture.asset(AppIcons.icCalendar),
      ),
      autoValidateMode: AutovalidateMode.onUserInteraction,
      validator: validator,
      onTap: () => _showDatePickerDialog(context),
    );
  }

  Future<void> _showDatePickerDialog(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: enablePastDates ? DateTime(20000) : DateTime.now(),
      lastDate: DateTime(DateTime.now().year + 20),
    );

    if (date != null) {
      onDateChange(date);
    }
  }
}

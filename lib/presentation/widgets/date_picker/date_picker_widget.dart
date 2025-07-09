import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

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
      key: selected != null ? ValueKey(selected) : null,
      controller: TextEditingController(text: selected?.todMMMYyyy() ?? ''),
      hintText: hintText,
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.done,
      enabled: enabled,
      prefixIcon: SvgPicture.asset(AppIcons.icCalendar),
      autoValidateMode: AutovalidateMode.onUserInteraction,
      validator: validator,
      onTap: () => _showDatePickerDialog(context),
    );
  }

  Future<void> _showDatePickerDialog(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: selected ?? DateTime.now(),
      firstDate: enablePastDates ? DateTime(2000) : DateTime.now(),
      lastDate: DateTime(DateTime.now().year + 20),
    );

    if (date != null) {
      onDateChange(date);
    }
  }
}

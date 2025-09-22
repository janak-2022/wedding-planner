import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class TimePickerWidget extends StatelessWidget {
  const TimePickerWidget({
    super.key,
    this.selected,
    this.validator,
    this.enabled = true,
    this.use24HourFormat = false,
    required this.hintText,
    required this.onTimeChange,
  });

  final bool enabled;
  final String hintText;
  final TimeOfDay? selected;
  final bool use24HourFormat;
  final FormFieldValidator<String>? validator;
  final ValueChanged<TimeOfDay> onTimeChange;

  @override
  Widget build(BuildContext context) {
    return InputTextWidget(
      key: selected != null ? ValueKey(selected) : null,
      controller: TextEditingController(text: _formatTime(selected)),
      hintText: hintText,
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.done,
      enabled: enabled,
      prefixIcon: SvgPicture.asset(AppIcons.icTimerInput),
      autoValidateMode: AutovalidateMode.onUserInteraction,
      validator: validator,
      onTap: () => _showTimePickerDialog(context),
    );
  }

  String _formatTime(TimeOfDay? time) {
    if (time == null) return '';

    if (use24HourFormat) {
      // Format as HH:mm (24-hour format)
      final hour = time.hour.toString().padLeft(2, '0');
      final minute = time.minute.toString().padLeft(2, '0');
      return '$hour:$minute';
    } else {
      // Format as h:mm AM/PM (12-hour format)
      final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
      final minute = time.minute.toString().padLeft(2, '0');
      final period = time.period == DayPeriod.am ? 'AM' : 'PM';
      return '$hour:$minute $period';
    }
  }

  Future<void> _showTimePickerDialog(BuildContext context) async {
    final initialTime = selected ?? TimeOfDay.now();

    final roundedTime = TimeOfDay(
      hour: initialTime.hour.round(),
      minute: 0,
    );

    final time = await showTimePicker(
      context: context,
      initialTime: roundedTime,
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            alwaysUse24HourFormat: use24HourFormat,
          ),
          child: child!,
        );
      },
    );

    if (time != null) {
      onTimeChange(time);
    }
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class DateTimePickerWidget extends StatelessWidget {
  const DateTimePickerWidget({
    super.key,
    this.selected,
    this.validator,
    this.enabled = true,
    this.enablePastDates = false,
    this.use24HourFormat = false,
    required this.hintText,
    required this.onDateTimeChanged,
  });

  final bool enabled;
  final String hintText;
  final DateTime? selected;
  final bool enablePastDates;
  final bool use24HourFormat;
  final FormFieldValidator<String>? validator;
  final ValueChanged<DateTime> onDateTimeChanged;

  @override
  Widget build(BuildContext context) {
    return InputTextWidget(
      controller: TextEditingController(
        text: selected != null ? _formatDateTime(selected!) : '',
      ),
      hintText: hintText,
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.done,
      enabled: enabled,
      prefixIcon: SvgPicture.asset(AppIcons.icCalendar),
      autoValidateMode: AutovalidateMode.onUserInteraction,
      validator: validator,
      onTap: () => _showDateTimePickerDialog(context),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    final dateStr = dateTime.todMMMYyyy();
    final timeOfDay = TimeOfDay.fromDateTime(dateTime);

    final hour = use24HourFormat
        ? timeOfDay.hour.toString().padLeft(2, '0')
        : (timeOfDay.hourOfPeriod == 0 ? 12 : timeOfDay.hourOfPeriod)
              .toString();
    final minute = timeOfDay.minute.toString().padLeft(2, '0');
    final suffix = use24HourFormat
        ? ''
        : timeOfDay.period == DayPeriod.am
        ? ' AM'
        : ' PM';

    return '$dateStr $hour:$minute$suffix';
  }

  Future<void> _showDateTimePickerDialog(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: selected ?? DateTime.now(),
      firstDate: enablePastDates ? DateTime(2000) : DateTime.now(),
      lastDate: DateTime(DateTime.now().year + 20),
    );

    if (date == null) return;

    final time = await showTimePicker(
      context: context,
      initialTime: selected != null
          ? TimeOfDay.fromDateTime(selected!)
          : TimeOfDay.now(),
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            alwaysUse24HourFormat: use24HourFormat,
          ),
          child: child!,
        );
      },
    );

    if (time == null) return;

    final dateTime = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );

    onDateTimeChanged(dateTime);
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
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
      key: selected != null ? ValueKey(selected) : null,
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
    final format = use24HourFormat
        ? DateFormat('d MMM y HH:mm')
        : DateFormat('d MMM y h:mm a');
    return format.format(dateTime);
  }

  DateTime getInitialDate() {
    final now = DateTime.now();
    return (selected == null || (!enablePastDates && selected!.isBefore(now)))
        ? now
        : selected!;
  }

  Future<void> _showDateTimePickerDialog(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: getInitialDate(),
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

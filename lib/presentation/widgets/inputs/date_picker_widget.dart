import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/core/index.dart';

import 'input_text_widget.dart';

class DatePickerWidget extends StatefulWidget {
  const DatePickerWidget({
    super.key,
    this.selected,
    this.enabled = true,
    this.validator,
    required this.hintText,
    required this.onDateChange,
  });

  final bool enabled;
  final String hintText;
  final DateTime? selected;
  final FormFieldValidator<String>? validator;
  final ValueChanged<DateTime> onDateChange;

  @override
  State<DatePickerWidget> createState() => _DatePickerWidgetState();
}

class _DatePickerWidgetState extends State<DatePickerWidget> {
  final controller = TextEditingController();

  @override
  void didUpdateWidget(covariant DatePickerWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selected != widget.selected) {
      controller.text = widget.selected?.todMMMYyyy() ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return InputTextWidget(
      controller: controller,
      hintText: widget.hintText,
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.done,
      enabled: widget.enabled,
      suffixIcon: Padding(
        padding: EdgeInsets.all(16),
        child: SvgPicture.asset(AppIcons.icCalendar),
      ),
      autoValidateMode: AutovalidateMode.onUserInteraction,
      validator: widget.validator,
      onTap: () => _showDatePickerDialog(context),
    );
  }

  Future<void> _showDatePickerDialog(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(DateTime.now().year + 20),
    );

    if (date != null) {
      widget.onDateChange(date);
      controller.text = date.todMMMYyyy();
    }
  }
}

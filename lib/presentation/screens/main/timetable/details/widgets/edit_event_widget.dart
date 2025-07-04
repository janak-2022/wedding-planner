import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class EditEventWidget extends StatefulWidget {
  const EditEventWidget({super.key});

  @override
  State<EditEventWidget> createState() => _EditEventWidgetState();
}

class _EditEventWidgetState extends State<EditEventWidget> {
  final eventTitleInput = TextEditingController();
  final dateInput = ValueNotifier<DateTime?>(null);
  final startTime = ValueNotifier<TimeOfDay?>(null);
  final endTime = ValueNotifier<TimeOfDay?>(null);
  final notesInput = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.only(left: 20),
            child: Text(
              "Edit Music Ceremony",
              style: context.textStyles.textStyle22.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _TitleInputWidget(eventTitleInput: eventTitleInput),
                  SizedBox(height: 10),
                  _DateInputWidget(
                    date: dateInput,
                    onSelect: (value) {
                      dateInput.value = value;
                    },
                  ),
                  SizedBox(height: 10),
                  _TimeInputWidget(
                    startTime: startTime,
                    endTime: endTime,
                    onSelect: (value1, value2) {
                      startTime.value = value1;
                      endTime.value = value2;
                    },
                  ),
                  SizedBox(height: 10),
                  _NotesInputWidget(notesInput: notesInput),
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(20),
            child: ButtonWidget.elevated(
              text: context.strings.save,
              autoResize: false,
              onPressed: () => {},
            ),
          ),
          TextButton(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  AppIcons.icDelete,
                  colorFilter: ColorFilter.mode(
                    AppColors.cRed,
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(width: 5),
                Text(
                  "Delete Event",
                  style: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.cRed,
                  ),
                ),
              ],
            ),
            onPressed: () => {},
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _TitleInputWidget extends StatelessWidget {
  const _TitleInputWidget({required this.eventTitleInput});

  final TextEditingController eventTitleInput;

  @override
  Widget build(BuildContext context) {
    return InputTextWidget(
      controller: eventTitleInput,
      hintText: "Event Title",
      prefixIcon: SvgPicture.asset(AppIcons.icEvent),
      textInputAction: TextInputAction.next,
    );
  }
}

class _DateInputWidget extends StatelessWidget {
  const _DateInputWidget({required this.date, required this.onSelect});

  final ValueNotifier<DateTime?> date;
  final void Function(DateTime?) onSelect;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: date,
      builder: (context, snapshot, _) {
        return DatePickerWidget(
          selected: snapshot,
          enablePastDates: true,
          hintText: context.strings.date,
          onDateChange: (value) => onSelect.call(value),
        );
      },
    );
  }
}

class _TimeInputWidget extends StatelessWidget {
  const _TimeInputWidget({
    required this.startTime,
    required this.endTime,
    required this.onSelect,
  });

  final ValueNotifier<TimeOfDay?> startTime;
  final ValueNotifier<TimeOfDay?> endTime;
  final void Function(TimeOfDay?, TimeOfDay?) onSelect;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ValueListenableBuilder(
            valueListenable: startTime,
            builder: (context, snapshot, _) {
              return TimePickerWidget(
                selected: snapshot,
                hintText: "Start Time",
                onTimeChange: (value) => onSelect.call(value, endTime.value),
              );
            },
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: ValueListenableBuilder(
            valueListenable: endTime,
            builder: (context, snapshot, _) {
              return TimePickerWidget(
                selected: snapshot,
                hintText: "End Time",
                onTimeChange: (value) => onSelect.call(startTime.value, value),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _NotesInputWidget extends StatelessWidget {
  const _NotesInputWidget({required this.notesInput});

  final TextEditingController notesInput;

  @override
  Widget build(BuildContext context) {
    return InputTextWidget(
      controller: notesInput,
      hintText: "Add Notes",
      textInputAction: TextInputAction.done,
      maxLines: 4,
      maxLength: 400,
    );
  }
}

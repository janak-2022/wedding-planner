import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

Future<ActivityParams?> showActivityDetailsAlert(
  BuildContext context, {
  ActivityParams? item,
}) async {
  return await showFixedHeightBottomSheetDialog<ActivityParams>(
    context,
    fixedHeight: 600,
    child: ActivityDetailsWidget(item: item),
  );
}

class ActivityDetailsWidget extends StatefulWidget {
  const ActivityDetailsWidget({super.key, this.item});

  final ActivityParams? item;

  @override
  State<ActivityDetailsWidget> createState() => _ActivityDetailsWidgetState();
}

class _ActivityDetailsWidgetState extends State<ActivityDetailsWidget> {
  final formKey = GlobalKey<FormState>();

  final title = TextEditingController();
  final date = ValueNotifier<DateTime?>(null);
  final startTime = ValueNotifier<TimeOfDay?>(null);
  final endTime = ValueNotifier<TimeOfDay?>(null);
  final description = TextEditingController();

  @override
  void initState() {
    super.initState();
    title.text = widget.item?.name ?? '';
    date.value = widget.item?.date;
    startTime.value = widget.item?.startTime;
    endTime.value = widget.item?.endTime;
    description.text = widget.item?.note ?? '';
  }

  @override
  void dispose() {
    title.dispose();
    date.dispose();
    startTime.dispose();
    endTime.dispose();
    description.dispose();
    super.dispose();
  }

  void _onSaveActivity(BuildContext context) {
    if (formKey.currentState?.validate() ?? false) {
      final params = (widget.item ?? ActivityParams()).copyWith(
        id: widget.item?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        name: title.text,
        date: date.value,
        startTime: startTime.value,
        endTime: endTime.value,
        note: description.text,
      );

      context.pop(params);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      child: Form(
        key: formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.item != null
                  ? context.strings.editActivity
                  : context.strings.addNewActivity,
              style: context.textStyles.textStyle22.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 16),
            InputTextWidget(
              controller: title,
              hintText: context.strings.subActivity,
              prefixIcon: SvgPicture.asset(AppIcons.icEvent),
              textCapitalization: TextCapitalization.words,
              inputFormatters: [CapitalizeWordsFormatter()],
              validator: (value) => context.validator.validateEmptyField(
                value,
                context.strings.erActivityNameEmpty,
              ),
            ),
            SizedBox(height: 10),
            ValueListenableBuilder(
              valueListenable: date,
              builder: (context, snapshot, _) {
                return DatePickerWidget(
                  hintText: context.strings.date,
                  selected: snapshot,
                  onDateChange: (value) => date.value = value,
                  validator: (value) => context.validator.validateEmptyField(
                    value,
                    context.strings.erActivityDateEmpty,
                  ),
                );
              },
            ),
            SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ValueListenableBuilder(
                    valueListenable: startTime,
                    builder: (context, snapshot, _) {
                      return TimePickerWidget(
                        hintText: context.strings.startTime,
                        selected: snapshot,
                        onTimeChange: (value) => startTime.value = value,
                        validator: (value) =>
                            context.validator.validateEmptyField(
                              value,
                              context.strings.erStartTimeEmpty,
                            ),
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
                        hintText: context.strings.endTime,
                        selected: snapshot,
                        onTimeChange: (value) => endTime.value = value,
                        validator: (value) =>
                            context.validator.validateEmptyField(
                              value,
                              context.strings.erEndTimeEmpty,
                            ),
                      );
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            InputTextWidget(
              controller: description,
              hintText: context.strings.addANotes,
              maxLines: 5,
              maxLength: 400,
            ),
            Spacer(),
            ButtonWidget.elevated(
              text: context.strings.save,
              autoResize: false,
              onPressed: () => _onSaveActivity(context),
            ),
            ...widget.item != null
                ? [
                    SizedBox(height: 16),
                    TextButton.icon(
                      label: Text(context.strings.deleteActivity),
                      icon: SvgPicture.asset(
                        AppIcons.icDelete,
                        width: 18,
                        height: 18,
                        colorFilter: ColorFilter.mode(
                          AppColors.cRed,
                          BlendMode.srcIn,
                        ),
                      ),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.cRed,
                        textStyle: context.textStyles.textStyle16.copyWith(
                          fontWeight: FontWeight.w500,
                          height: 1.5,
                        ),
                        iconColor: AppColors.cRed,
                      ),
                      onPressed: () =>
                          context.pop(widget.item?.copyWith(deleted: true)),
                    ),
                  ]
                : [],
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

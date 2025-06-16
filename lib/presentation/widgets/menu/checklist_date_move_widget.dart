import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class ChecklistDateMoveWidget extends StatefulWidget {
  const ChecklistDateMoveWidget({super.key});

  @override
  State<ChecklistDateMoveWidget> createState() =>
      _ChecklistDateMoveWidgetState();
}

class _ChecklistDateMoveWidgetState extends State<ChecklistDateMoveWidget> {
  final formKey = GlobalKey<FormState>();

  final date = ValueNotifier<DateTime?>(null);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ValueListenableBuilder(
        valueListenable: date,
        builder: (context, snapshot, _) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(width: 20),
                  Text(
                    context.strings.moveTo,
                    style: context.textStyles.textStyle22.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Spacer(),
                  IconButton(
                    icon: Icon(
                      Icons.close_rounded,
                      color: AppColors.cTextLight,
                    ),
                    style: IconButton.styleFrom(
                      iconSize: 26,
                      padding: EdgeInsets.symmetric(vertical: 6, horizontal: 6),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () => context.pop(),
                  ),
                  SizedBox(width: 10),
                ],
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Form(
                  key: formKey,
                  child: DatePickerWidget(
                    selected: snapshot,
                    hintText: context.strings.selectDate,
                    onDateChange: (value) => date.value = value,
                    validator: (value) => context.validator.validateEmptyField(
                      value,
                      context.strings.erSelectDateEmpty,
                    ),
                  ),
                ),
              ),
              Spacer(),
              Row(
                children: [
                  SizedBox(width: 20),
                  Expanded(
                    child: ButtonWidget.outline(
                      text: context.strings.cancel,
                      autoResize: false,
                      onPressed: () => context.pop(),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: ButtonWidget.elevated(
                      text: context.strings.move,
                      autoResize: false,
                      onPressed: () {
                        if (formKey.currentState?.validate() ?? false) {
                          context.pop(snapshot);
                        }
                      },
                    ),
                  ),
                  SizedBox(width: 20),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class ChecklistPriorityMoveWidget extends StatefulWidget {
  const ChecklistPriorityMoveWidget({super.key});

  @override
  State<ChecklistPriorityMoveWidget> createState() =>
      _ChecklistPriorityMoveWidgetState();
}

class _ChecklistPriorityMoveWidgetState
    extends State<ChecklistPriorityMoveWidget> {
  final status = ValueNotifier<TaskPriority?>(null);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ValueListenableBuilder(
        valueListenable: status,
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
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: List.generate(TaskPriority.values.length, (
                      index,
                    ) {
                      return _StatusItemWidget(
                        item: TaskPriority.values[index],
                        checked: TaskPriority.values[index] == snapshot,
                        onTap: () => status.value = TaskPriority.values[index],
                      );
                    }),
                  ),
                ),
              ),
              SizedBox(height: 20),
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
                        if (snapshot != null) {
                          context.pop(snapshot);
                        } else {
                          context.strings.erSelectPriorityInvalid.showToast();
                        }
                      },
                    ),
                  ),
                  SizedBox(width: 20),
                ],
              ),
              SizedBox(height: 20),
            ],
          );
        },
      ),
    );
  }
}

class _StatusItemWidget extends StatelessWidget {
  const _StatusItemWidget({
    required this.item,
    this.checked = false,
    required this.onTap,
  });

  final TaskPriority item;
  final bool checked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          foregroundColor: AppColors.cTextDark,
          tapTargetSize: MaterialTapTargetSize.padded,
          alignment: Alignment.centerLeft,
          iconSize: 22,
          shape: RoundedRectangleBorder(
            side: BorderSide(
              color: checked
                  ? Theme.of(context).primaryColor
                  : AppColors.cDivider,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w600,
          ),
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              item.when(
                low: () => AppIcons.icFlag,
                medium: () => AppIcons.icFlag,
                high: () => AppIcons.icFlag,
              ),
              width: 20,
              height: 20,
            ),
            SizedBox(width: 8),
            Text(
              item.when(
                low: () =>
                    '${context.strings.priority}: ${context.strings.low}',
                medium: () =>
                    '${context.strings.priority}: ${context.strings.medium}',
                high: () =>
                    '${context.strings.priority}: ${context.strings.high}',
              ),
            ),
            Spacer(),
            Icon(
              Icons.radio_button_checked_rounded,
              color: checked
                  ? Theme.of(context).primaryColor
                  : Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }
}

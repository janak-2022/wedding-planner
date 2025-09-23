import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class AssignTaskWidget extends StatelessWidget {
  const AssignTaskWidget({
    required this.task,
    this.editable = true,
    this.onInvite,
  });

  final bool editable;
  final ValueNotifier<DropDown?> task;
  final VoidCallback? onInvite;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: context.read<UsersCubit>().items,
      builder: (context, items, _) {
        return ValueListenableBuilder(
          valueListenable: task,
          builder: (context, snapshot, _) {
            return CustomFormDropdownButton2<DropDown>(
              hint: context.strings.assignTask,
              value: items.contains(snapshot) ? snapshot : null,
              hintIcon: SvgPicture.asset(AppIcons.icAssignTask),
              dropdownItems: items,
              onChanged: (value) {
                if (value == snapshot) {
                  task.value = null;
                } else {
                  task.value = value;
                }
              },
              itemBuilder: (item, index) {
                return Row(
                  children: [
                    Text(item.name, style: context.textStyles.textStyle16),
                  ],
                );
              },
              bottomWidget: TextButton(
                style: TextButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      context.strings.personNotFound,
                      style: context.textStyles.textStyle16.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      context.strings.invite,
                      style: context.textStyles.textStyle16.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).primaryColorDark,
                      ),
                    ),
                    const SizedBox(width: 6),
                    InfoIconWidget(
                      size: 16,
                      color: Theme.of(context).primaryColorDark,
                      tooltip: context.strings.infoChecklistAssign,
                    ),
                  ],
                ),
                onPressed: () => onInvite?.call(),
              ),
              selectedItemBuilder: (item, index) {
                return Row(
                  children: [
                    SvgPicture.asset(AppIcons.icAssignTask),
                    const SizedBox(width: 10),
                    Text(item.name, style: context.textStyles.textStyle16),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }
}

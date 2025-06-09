import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class AssignTaskWidget extends StatelessWidget {
  const AssignTaskWidget({required this.task, this.editable = true});

  final ValueNotifier<DropDown?> task;
  final bool editable;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: context.read<TaskCubit>().items,
      builder: (context, items, _) {
        return ValueListenableBuilder(
          valueListenable: task,
          builder: (context, snapshot, _) {
            return CustomFormDropdownButton2<DropDown>(
              hint: context.strings.assignTask,
              value: snapshot,
              hintIcon: SvgPicture.asset(AppIcons.icAssignTask),
              dropdownItems: items,
              onChanged: (value) => task.value = value,
              itemBuilder: (item, index) {
                return Text(item.name, style: context.textStyles.textStyle16);
              },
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

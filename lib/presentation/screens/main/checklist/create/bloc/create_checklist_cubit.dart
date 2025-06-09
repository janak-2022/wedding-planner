import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/core/router/router_builder.dart';
import 'package:perfect_wedding_planner/data/index.dart';
import 'package:perfect_wedding_planner/data/models/enum/task_priority.dart';

part 'create_checklist_cubit.freezed.dart';
part 'create_checklist_state.dart';

class CreateChecklistCubit extends Cubit<CreateChecklistState> {
  CreateChecklistCubit() : super(const CreateChecklistState.initial());

  final formKey = GlobalKey<FormState>();

  final taskTitle = TextEditingController();
  final dueDate = ValueNotifier<DateTime?>(null);
  final category = TextEditingController();
  final assignTask = ValueNotifier<DropDown?>(null);
  final notes = TextEditingController();
  final task = ValueNotifier<TaskStatus?>(null);
  final priority = ValueNotifier<TaskPriority?>(null);
  final tags = ValueNotifier<List<DropDown>>([]);
  final attachments = ValueNotifier<List<String>>([]);

  Future<void> navigateToCategoryScreen(BuildContext context) async {
    final result = await CategoriesRoute().push<Category?>(context);
    if (result != null) {
      category.text = result.name;
    }
  }
}

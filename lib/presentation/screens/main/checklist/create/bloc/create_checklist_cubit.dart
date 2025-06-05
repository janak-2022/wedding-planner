import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/data/index.dart';
import 'package:perfect_wedding_planner/data/models/enum/task_priority.dart';

part 'create_checklist_state.dart';

part 'create_checklist_cubit.freezed.dart';

class CreateChecklistCubit extends Cubit<CreateChecklistState> {
  CreateChecklistCubit() : super(const CreateChecklistState.initial());

  final formKey = GlobalKey<FormState>();

  final taskTitle = TextEditingController();
  final dueDate = TextEditingController();
  final category = TextEditingController();
  final assignTask = TextEditingController();
  final notes = TextEditingController();
  final task = ValueNotifier<TaskStatus?>(null);
  final priority = ValueNotifier<TaskPriority?>(null);
  final tags = ValueNotifier<List<DropDown>>([]);
  final attachments = ValueNotifier<List<String>>([]);
}

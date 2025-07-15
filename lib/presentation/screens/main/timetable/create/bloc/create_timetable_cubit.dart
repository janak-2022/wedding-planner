import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'create_timetable_cubit.freezed.dart';
part 'create_timetable_state.dart';

class CreateTimetableCubit extends Cubit<CreateTimetableState> {
  CreateTimetableCubit(this._createTimetableUC, this._updateTimetableUC)
    : super(const CreateTimetableState.initial());

  final CreateTimetableUC _createTimetableUC;
  final UpdateTimetableUC _updateTimetableUC;

  final formKey = GlobalKey<FormState>();
  final data = ValueNotifier<Timetable?>(null);

  final image = ValueNotifier<String>('');
  final title = TextEditingController();
  final date = ValueNotifier<DateTime?>(null);
  final startTime = ValueNotifier<TimeOfDay?>(null);
  final endTime = ValueNotifier<TimeOfDay?>(null);
  final description = TextEditingController();
  final activities = ValueNotifier<List<ActivityParams>>([]);

  void init(BuildContext context) {
    data.value = context.getExtras<Timetable>();

    if (data.value != null) {
      image.value = data.value?.cover ?? '';
      title.text = data.value?.name ?? '';
      date.value = data.value?.date;
      startTime.value = data.value?.startTime ?? TimeOfDay(hour: 0, minute: 0);
      endTime.value = data.value?.endTime ?? TimeOfDay(hour: 0, minute: 0);
      description.text = data.value?.note ?? '';
      activities.value =
          data.value?.activity.map((e) => e.toParams()).toList() ?? [];
    }
  }

  Future<void> onSelectImage(BuildContext context) async {
    final result = await showMediaPick(context);

    if ([MediaType.camera, MediaType.gallery].contains(result)) {
      final file = await ImagePicker().pickImage(
        source: result == MediaType.gallery
            ? ImageSource.gallery
            : ImageSource.camera,
      );

      if (file != null) {
        image.value = file.path;
      }
    }
  }

  Future<void> onActivitySelected(
    BuildContext context, {
    ActivityParams? item,
  }) async {
    final result = await showActivityDetailsAlert(context, item: item);
    if (result != null) {
      final index = activities.value.indexWhere((e) => e.id == result.id);

      if (index != -1) {
        final items = [...activities.value];
        if (result.deleted) {
          activities.value = items..removeWhere((e) => e.id == result.id);
        } else {
          activities.value = items.updateAt(index, result);
        }
      } else {
        activities.value = [...activities.value, result];
      }
    }
  }

  Future<void> onSaveTimetable(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      emit(const CreateTimetableState.submit());

      final params = TimetableParams(
        id: data.value?.id,
        name: title.text.trim(),
        date: date.value,
        startTime: startTime.value,
        endTime: endTime.value,
        note: description.text.trim(),
        image: image.value,
        cover: image.value.isNotEmpty && image.value.isLocalFile,
        activity: activities.value,
      );

      if (data.value != null) {
        (await _updateTimetableUC(params)).fold(
          (error) {
            error.message.showSnackBar();
            emit(CreateTimetableState.failed(error.message));
          },
          (response) {
            context.read<EventCubit>().refresh();
            emit(const CreateTimetableState.success());
            context.pop(response.data);
          },
        );
      } else {
        (await _createTimetableUC(params)).fold(
          (error) {
            error.message.showSnackBar();
            emit(CreateTimetableState.failed(error.message));
          },
          (response) {
            context.read<EventCubit>().refresh();
            emit(const CreateTimetableState.success());
            context.pop(response.data);
          },
        );
      }
    }
  }
}

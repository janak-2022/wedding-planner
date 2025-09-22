import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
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
      startTime.value = data.value?.startTime;
      endTime.value = data.value?.endTime;
      description.text = data.value?.note ?? '';
      activities.value = data.value?.activities ?? [];
    }
  }

  Future<void> onSelectImage(BuildContext context, String? image) async {
    final result = await GalleryRoute($extra: image).push<String>(context);
    if (result != null) {
      this.image.value = result;
    }
  }

  TimeOfDay? getStartTime() {
    if (activities.value.isNotEmpty) {
      return activities.value.last.endTime;
    } else {
      return startTime.value;
    }
  }

  int _toMinutes(TimeOfDay? t) => (t?.hour ?? 0) * 60 + (t?.minute ?? 0);

  Future<void> onActivitySelected(
    BuildContext context, {
    ActivityParams item = const ActivityParams(),
  }) async {
    final t = item.copyWith(
      date: item.date ?? date.value,
      startTime: item.startTime ?? getStartTime(),
    );

    final result = await showActivityDetailsAlert(context, item: t);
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

      final items = [...activities.value]
        ..sort((a, b) {
          return _toMinutes(a.startTime).compareTo(_toMinutes(b.startTime));
        });

      activities.value = items;
    }
  }

  Future<void> onSaveTimetable(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      emit(const CreateTimetableState.submit());

      final note = description.text.trim();

      final activities = this.activities.value.map((element) {
        if (data.value?.activities?.any((e) => e.id == element.id) ?? false) {
          return element;
        }

        return element.copyWith(id: null);
      }).toList();

      final params = TimetableParams(
        id: data.value?.id,
        name: title.text.trim(),
        date: date.value,
        startTime: startTime.value,
        endTime: endTime.value,
        note: note.isNotEmpty ? note : null,
        cover: image.value.isNotEmpty && image.value.isLocalFile,
        coverUrl: image.value.isNotEmpty ? image.value : null,
        activity: activities,
      );

      if (data.value?.id.isNotEmpty ?? false) {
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

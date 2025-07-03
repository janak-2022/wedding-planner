import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'create_timetable_cubit.freezed.dart';
part 'create_timetable_state.dart';

class CreateTimetableCubit extends Cubit<CreateTimetableState> {
  CreateTimetableCubit() : super(const CreateTimetableState.initial());

  final image = ValueNotifier<String>('');
  final title = TextEditingController();
  final date = ValueNotifier(DateTime.now());
  final startTime = ValueNotifier(DateTime.now());
  final endTime = ValueNotifier(DateTime.now());
  final description = TextEditingController();
  final activities = ValueNotifier<List<ActivityParams>>([]);

  void init(BuildContext context){
    activities.value = [ActivityParams()];
  }

  Future<void> onSelectImage(BuildContext context) async {
    final result = await showImagePick(context);

    if ([ImageType.camera, ImageType.gallery].contains(result)) {
      final file = await ImagePicker().pickImage(
        source: result == ImageType.gallery ? ImageSource.gallery : ImageSource.camera,
      );

      if (file != null) {
        image.value = file.path;
      }
    }
  }
}

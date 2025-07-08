import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'create_countdown_cubit.freezed.dart';
part 'create_countdown_state.dart';

class CreateCountdownCubit extends Cubit<CreateCountdownState> {
  CreateCountdownCubit() : super(const CreateCountdownState.initial());

  final formKey = GlobalKey<FormState>();

  final title = TextEditingController();
  final data = ValueNotifier(Countdown());

  Future<void> onSelectTemplate(BuildContext context, {TemplateType? template}) async {
    final result = await CountdownTemplateRoute($extra: template).push<TemplateType>(context);
    if (result != null) {
      data.value = data.value.copyWith(layout: result.name);
    }
  }

  Future<void> onSelectImage(BuildContext context) async {
    final result = await showImagePick(context);

    if ([ImageType.camera, ImageType.gallery].contains(result)) {
      final file = await ImagePicker().pickImage(
        source: result == ImageType.gallery ? ImageSource.gallery : ImageSource.camera,
      );

      if (file != null) {
        data.value = data.value.copyWith(cover: file.path);
      }
    }
  }

  Future<void> onSaveCountdown(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {}
  }

  Future<void> onDeleteCountdown(BuildContext context) async {
    final result = await showDeleteConfirmationDialog(
      context,
      message: context.strings.deleteCountdownMessage,
    );
    if (result == true) {}
  }
}

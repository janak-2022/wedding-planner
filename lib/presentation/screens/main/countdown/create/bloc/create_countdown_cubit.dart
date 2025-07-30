import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'create_countdown_cubit.freezed.dart';
part 'create_countdown_state.dart';

class CreateCountdownCubit extends Cubit<CreateCountdownState> {
  CreateCountdownCubit(
    this._getCountdownUC,
    this._createCountdownUC,
    this._updateCountdownUC,
    this._deleteCountdownUC,
  ) : super(const CreateCountdownState.initial());

  final GetCountdownUC _getCountdownUC;
  final CreateCountdownUC _createCountdownUC;
  final UpdateCountdownUC _updateCountdownUC;
  final DeleteCountdownUC _deleteCountdownUC;

  final formKey = GlobalKey<FormState>();

  final title = TextEditingController();
  final data = ValueNotifier(Countdown());

  Future<void> onSelectTemplate(
    BuildContext context, {
    TemplateType? template,
  }) async {
    final result = await CountdownTemplateRoute(
      $extra: template,
    ).push<TemplateType>(context);
    if (result != null) {
      data.value = data.value.copyWith(layout: result.name);
    }
  }

  Future<void> onSelectImage(BuildContext context, String? image) async {
    final result = await GalleryRoute($extra: image).push<String>(context);
    if (result != null) {
      data.value = data.value.copyWith(cover: result);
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

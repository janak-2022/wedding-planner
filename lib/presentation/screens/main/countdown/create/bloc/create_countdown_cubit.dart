import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:home_widget/home_widget.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'create_countdown_cubit.freezed.dart';
part 'create_countdown_state.dart';

class CreateCountdownCubit extends Cubit<CreateCountdownState> {
  CreateCountdownCubit(
    this._getCountdownUC,
    this._createCountdownUC,
    this._updateCountdownUC,
    this._deleteCountdownUC,
    this._homeWidgetService,
  ) : super(const CreateCountdownState.initial());

  final GetCountdownUC _getCountdownUC;
  final CreateCountdownUC _createCountdownUC;
  final UpdateCountdownUC _updateCountdownUC;
  final DeleteCountdownUC _deleteCountdownUC;
  final HomeWidgetService _homeWidgetService;

  final formKey = GlobalKey<FormState>();

  final title = TextEditingController();
  final data = ValueNotifier(Countdown());

  void init(BuildContext context) {
    data.value = context.getExtras<Countdown>() ?? Countdown();
    title.text = data.value.title;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (data.value.id.isNotEmpty) {
        _getCountdownDetails(context, data.value.id);
      }
    });
  }

  Future<void> updateCountdownWidget(
    String eventName,
    DateTime targetDate,
  ) async {
    await HomeWidget.saveWidgetData<String>('eventName', eventName);
    await HomeWidget.saveWidgetData<String>(
      'targetDate',
      targetDate.toIso8601String(),
    );

    // Update widget
    await HomeWidget.updateWidget(
      name: 'CountdownWidget',
      iOSName: 'CountdownWidget',
    );
  }

  Future<void> _getCountdownDetails(BuildContext context, String id) async {
    emit(const CreateCountdownState.loading());
    (await _getCountdownUC(id)).fold(
      (error) => emit(const CreateCountdownState.failed()),
      (response) {
        if (response.data != null) {
          data.value = response.data ?? data.value;
        }
        emit(const CreateCountdownState.success());
      },
    );
  }

  void onSelectTemplate(BuildContext context, {TemplateType? template}) {
    CountdownTemplateRoute($extra: template).push<TemplateType>(context).then(
      (result) {
        if (result != null) {
          data.value = data.value.copyWith(layout: result);
        }
      },
    );
  }

  Future<void> onSelectImage(BuildContext context, String? image) async {
    final result = await GalleryRoute($extra: image).push<String>(context);
    if (result != null) {
      data.value = data.value.copyWith(cover: result);
    }
  }

  Future<void> onSaveCountdown(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      emit(const CreateCountdownState.submit());

      final params = data.value.params.copyWith(title: title.text);

      if (params.id?.isNotEmpty ?? false) {
        (await _updateCountdownUC(params)).fold(
          (error) {
            error.message.showSnackBar();
            emit(CreateCountdownState.failed());
          },
          (response) async {
            context.read<ProfileCubit>().invalidateProfile();
            await _onShowCountdownWidget(response.data);
            emit(const CreateCountdownState.success());
            context.pop(response.data);
          },
        );
      } else {
        (await _createCountdownUC(params)).fold(
          (error) {
            error.message.showSnackBar();
            emit(CreateCountdownState.failed());
          },
          (response) async {
            context.read<ProfileCubit>().invalidateProfile();
            await _onShowCountdownWidget(response.data);
            emit(const CreateCountdownState.success());
            context.pop(response.data);
          },
        );
      }
    }
  }

  Future<void> onDeleteCountdown(BuildContext context) async {
    final result = await showDeleteConfirmationDialog(
      context,
      message: context.strings.deleteCountdownMessage,
    );

    if (result == true) {
      LoadingDialog(context).show();
      (await _deleteCountdownUC(data.value.id)).fold(
        (error) => LoadingDialog(context).hide(),
        (response) {
          LoadingDialog(context).hide();
          context.pop(data.value.copyWith(deleted: true));
        },
      );
    }
  }

  Future<void> _onShowCountdownWidget(Countdown? data) async {
    if (data != null && data.widget == true) {
      await _homeWidgetService.updateCountdown(countdown: data);
    } else {
      await _homeWidgetService.disableCountdown();
    }
  }
}

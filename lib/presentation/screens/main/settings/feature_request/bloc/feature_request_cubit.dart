import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'feature_request_cubit.freezed.dart';
part 'feature_request_state.dart';

class FeatureRequestCubit extends Cubit<FeatureRequestState> {
  FeatureRequestCubit(this._featureRequestUC)
    : super(const FeatureRequestState.initial());

  final FeatureRequestUC _featureRequestUC;

  final formKey = GlobalKey<FormState>();

  final title = TextEditingController();
  final description = TextEditingController();

  Future<void> onSubmitFeatureQuestion(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      emit(const FeatureRequestState.loading());

      final params = FeatureParams(
        feature: title.text.trim(),
        description: description.text.trim(),
      );

      (await _featureRequestUC(params)).fold(
        (error) {
          error.message.showSnackBar();
          emit(const FeatureRequestState.failed());
        },
        (response) async {
          response.message.showToast();
          emit(const FeatureRequestState.success());
          await showFeedbackSuccessAlert(context);
          context.pop();
        },
      );
    }
  }

  @override
  Future<void> close() {
    title.dispose();
    description.dispose();
    return super.close();
  }
}

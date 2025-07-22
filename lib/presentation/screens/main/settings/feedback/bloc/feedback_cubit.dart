import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'feedback_cubit.freezed.dart';

part 'feedback_state.dart';

class FeedbackCubit extends Cubit<FeedbackState> {
  FeedbackCubit(this._submitFeedbackUC) : super(FeedbackState.initial());

  final SubmitFeedbackUC _submitFeedbackUC;

  final formKey = GlobalKey<FormState>();

  final question1 = ValueNotifier<String?>(null);
  final question2 = ValueNotifier<String?>(null);
  final description = TextEditingController();

  Future<void> onSubmitFeedback(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      emit(const FeedbackState.loading());

      final params = FeedbackParams(
        title: question1.value ?? '',
        module: question2.value ?? '',
        message: description.text.trim(),
      );

      (await _submitFeedbackUC(params)).fold(
        (error) {
          error.message.showSnackBar();
          emit(const FeedbackState.failed());
        },
        (response) async {
          response.message.showToast();
          emit(const FeedbackState.success());
          await showFeedbackSuccessAlert(context);
          context.pop();
        },
      );
    }
  }

  @override
  Future<void> close() {
    question1.dispose();
    question2.dispose();
    description.dispose();
    return super.close();
  }
}

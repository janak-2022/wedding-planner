import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'password_cubit.freezed.dart';

part 'password_state.dart';

class PasswordCubit extends Cubit<PasswordState> {
  PasswordCubit(this._resetPasswordUC) : super(const PasswordState.initial());

  final formKey = GlobalKey<FormState>();

  final ResetPasswordUC _resetPasswordUC;

  final password = TextEditingController();
  final confirmPassword = TextEditingController();

  Future<void> onResetPassword(BuildContext context) async {
    final extras = context.getExtras<VerificationParams>();

    if ((formKey.currentState?.validate() ?? false) && extras != null) {
      final params = extras.copyWith(password: password.text.trim());

      emit(const PasswordState.loading());
      (await _resetPasswordUC.call(params)).fold(
        (error) => emit(PasswordState.failed()),
        (response) {
          response.message.showToast();
          emit(PasswordState.success());
          LoginRoute().go(context);
        },
      );
    }
  }
}

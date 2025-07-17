import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'password_cubit.freezed.dart';
part 'password_state.dart';

class PasswordCubit extends Cubit<PasswordState> {
  PasswordCubit(this._resetPasswordUC, this._changePasswordUC)
    : super(const PasswordState.initial());

  final formKey = GlobalKey<FormState>();

  final ResetPasswordUC _resetPasswordUC;
  final ChangePasswordUC _changePasswordUC;

  final password = TextEditingController();
  final newPassword = TextEditingController();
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

  Future<void> onChangePassword(BuildContext context) async {
    if ((formKey.currentState?.validate() ?? false)) {
      emit(const PasswordState.loading());

      final params = PasswordParams(
        currentPassword: password.text.trim(),
        newPassword: newPassword.text.trim(),
      );

      (await _changePasswordUC.call(params)).fold(
        (error) {
          error.message.showToast();
          emit(PasswordState.failed());
        },
        (response) {
          response.message.showToast();
          emit(PasswordState.success());
          context.pop();
        },
      );
    }
  }
}

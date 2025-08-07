import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'register_cubit.freezed.dart';
part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(const RegisterState.initial());

  final formKey = GlobalKey<FormState>();

  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final conPassword = TextEditingController();
  final invitationCode = TextEditingController();
  final referralCode = TextEditingController();

  final isAgreeToGDPR = ValueNotifier(false);

  void onRegisterUser(BuildContext context) {
    if (formKey.currentState?.validate() ?? false) {
      if (!isAgreeToGDPR.value) {
        context.strings.erGDPRSelect.showSnackBar();
        return;
      }

      final params = RegisterParams(
        name: name.text.trim(),
        email: email.text.trim(),
        password: password.text.trim(),
        inviteCode: invitationCode.text.trim(),
        referralCode: referralCode.text.trim(),
      );

      PhoneNumberRoute($extra: params).pushReplacement(context);
    }
  }

  @override
  Future<void> close() {
    name.dispose();
    email.dispose();
    password.dispose();
    conPassword.dispose();
    invitationCode.dispose();
    referralCode.dispose();
    return super.close();
  }
}

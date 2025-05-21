import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'register_cubit.freezed.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(const RegisterState.initial());

  final formKey = GlobalKey<FormState>();

  final name = TextEditingController(text: 'Janak Khimsuriya');
  final email = TextEditingController(text: 'janak@gmail.com');
  final password = TextEditingController(text: 'Admin@1234');
  final conPassword = TextEditingController(text: 'Admin@1234');
  final invitationCode = TextEditingController();

  void onRegisterUser(BuildContext context) {
    if (formKey.currentState?.validate() ?? false) {
      final params = RegisterParams(
        name: name.text.trim(),
        email: email.text.trim(),
        password: password.text.trim(),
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
    return super.close();
  }
}

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'register_cubit.freezed.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this._signupUC) : super(const RegisterState.initial());

  final SignupUC _signupUC;

  final formKey = GlobalKey<FormState>();

  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final conPassword = TextEditingController();
  final invitationCode = TextEditingController();

  final phone = MobileController(CountryItem.defaultCountry());
  final verificationCode = TextEditingController();

  void initRegister() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      name.clear();
      email.clear();
      password.clear();
      conPassword.clear();
      invitationCode.clear();
    });
  }

  void initMobile(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      verificationCode.clear();
      phone.updateCountry(country: CountryItem.defaultCountry());
    });
  }

  void register(BuildContext context) {
    if (formKey.currentState?.validate() ?? false) {
      PhoneNumberRoute().pushReplacement(context);
    }
  }

  Future<void> sendVerificationCode(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      emit(const RegisterState.loading());

      final params = RegisterParams(
        name: name.text.trim(),
        email: email.text.trim(),
        password: password.text.trim(),
        mobile: phone.mobileNumber,
        countryDialCode: phone.dialCode,
      );

      (await _signupUC(params)).fold(
        (error) {
          error.message.showSnackBar();
          emit(RegisterState.failed());
        },
        (response) {
          response.message.showToast();
          emit(RegisterState.success());
          PhoneVerifyRoute().push<bool>(context);
        },
      );
    }
  }

  void resendVerificationCode(BuildContext context) {
    /*if (formKey.currentState?.validate() ?? false) {
      PhoneVerifyRoute().push<bool>(context);
    }*/
  }

  void onVerificationCodeChanged(List<TextEditingController?> controllers) {
    final code = controllers.map((c) => c?.text ?? '').join();
    verificationCode.text = code;
  }

  void verifyPhone(BuildContext context) {
    if (formKey.currentState?.validate() ?? false) {}
  }
}

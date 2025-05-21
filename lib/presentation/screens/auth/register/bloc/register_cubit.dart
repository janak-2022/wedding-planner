import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'register_cubit.freezed.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this._signupUC, this._resendCodeUC, this._verifyCodeUC)
    : super(const RegisterState.initial());

  final SignupUC _signupUC;
  final ResendCodeUC _resendCodeUC;
  final VerifyCodeUC _verifyCodeUC;

  final formKey = GlobalKey<FormState>();

  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final conPassword = TextEditingController();
  final invitationCode = TextEditingController();

  final phone = MobileController(CountryItem.defaultCountry());
  final verificationCode = TextEditingController();

  final resendTimer = CountdownTimer(initialSeconds: 30);

  void initRegister() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      name.clear();
      email.clear();
      password.clear();
      conPassword.clear();
      invitationCode.clear();
      resendTimer.stop();
    });
  }

  void initMobile() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      verificationCode.clear();
      phone.updateCountry(country: CountryItem.defaultCountry());
      resendTimer.stop();
    });
  }

  void initVerification(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      verificationCode.clear();

      final dialCode = context.getPathParam(pDialCode);
      final mobile = context.getPathParam(pMobile);

      if (dialCode.isNotEmpty && mobile.isNotEmpty) {
        phone.dialCode = dialCode;
        phone.mobileNumber = mobile;
      }

      resendTimer.start();
    });
  }

  Future<void> sendVerificationCode(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      emit(const RegisterState.loading());

      final params = RegisterParams(
        name: name.text.trim(),
        email: email.text.trim(),
        password: password.text.trim(),
        mobile: phone.mobileNumber,
        countryDialCode: phone.plusDialCode,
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

  Future<void> resendVerificationCode(BuildContext context) async {
    emit(const RegisterState.resend());

    final params = VerificationParams(
      mobile: phone.mobileNumber,
      countryDialCode: phone.plusDialCode,
    );

    (await _resendCodeUC(params)).fold(
      (error) {
        error.message.showSnackBar();
        emit(RegisterState.failed());
      },
      (response) {
        resendTimer.start();
        response.message.showToast();
        emit(RegisterState.success());
      },
    );
  }

  Future<void> verifyPhone(BuildContext context) async {
    final code = verificationCode.text.trim();

    if (code.isEmpty) {
      context.strings.erVerificationCodeEmpty.showSnackBar();
    } else if (code.length < 6) {
      context.strings.erVerificationCodeInvalid.showSnackBar();
    } else {
      await _verifyUser(context);
    }
  }

  Future<void> _verifyUser(BuildContext context) async {
    emit(const RegisterState.loading());

    final params = VerificationParams(
      mobile: phone.mobileNumber,
      countryDialCode: phone.plusDialCode,
      otp: verificationCode.text.trim(),
    );

    (await _verifyCodeUC(params)).fold(
      (error) {
        error.message.showSnackBar();
        emit(RegisterState.failed());
      },
      (response) {
        response.message.showToast();
        emit(RegisterState.success());
        context.pop();
      },
    );
  }
}

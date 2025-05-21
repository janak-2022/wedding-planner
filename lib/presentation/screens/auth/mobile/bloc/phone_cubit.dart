import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'phone_cubit.freezed.dart';

part 'phone_state.dart';

class PhoneCubit extends Cubit<PhoneState> {
  PhoneCubit(
    this._signupUC,
    this._resendCodeUC,
    this._verifyCodeUC,
    this._forgotPasswordUC,
  ) : super(const PhoneState.initial());

  final formKey = GlobalKey<FormState>();

  final SignupUC _signupUC;
  final ResendCodeUC _resendCodeUC;
  final VerifyCodeUC _verifyCodeUC;
  final ForgotPasswordUC _forgotPasswordUC;

  final phone = MobileController(CountryItem.defaultCountry());
  final verificationCode = TextEditingController();

  final resendTimer = CountdownTimer(initialSeconds: 30);

  void init(BuildContext context) {
    if (context.routeName == RoutesNames.phoneVerify) {
      final extras = context.getExtras<VerificationParams>();

      if (extras != null && extras.mobile.isNotEmpty) {
        phone.mobileNumber = extras.mobile;
        phone.dialCode = extras.dialCode;

        resendTimer.start();
      }
    }
  }

  void onSendVerificationCode(BuildContext context) {
    if ((formKey.currentState?.validate() ?? false)) {
      final extras = context.getExtras<RegisterParams>();
      if (extras != null) {
        final params = extras.copyWith(
          mobile: phone.mobileNumber,
          countryDialCode: phone.plusDialCode,
        );

        _registerUser(context, params);
      } else {
        final params = VerificationParams(
          mobile: phone.mobileNumber,
          dialCode: phone.plusDialCode,
        );

        _forgotPassword(context, params);
      }
    }
  }

  Future<void> _registerUser(
    BuildContext context,
    RegisterParams params,
  ) async {
    emit(const PhoneState.loading());

    (await _signupUC(params)).fold(
      (error) {
        error.message.showSnackBar();
        emit(PhoneState.failed());
      },
      (response) {
        response.message.showToast();
        emit(PhoneState.success());

        final params = VerificationParams(
          mobile: phone.mobileNumber,
          dialCode: phone.dialCode,
        );

        PhoneVerifyRoute($extra: params).pushReplacement(context);
      },
    );
  }

  Future<void> _forgotPassword(
    BuildContext context,
    VerificationParams params,
  ) async {
    emit(const PhoneState.loading());

    (await _forgotPasswordUC(params)).fold(
      (error) {
        error.message.showSnackBar();
        emit(PhoneState.failed());
      },
      (response) {
        response.message.showToast();
        emit(PhoneState.success());

        final params = VerificationParams(
          mobile: phone.mobileNumber,
          dialCode: phone.dialCode,
        );

        PhoneVerifyRoute($extra: params).pushReplacement(context);
      },
    );
  }

  Future<void> resendVerificationCode(BuildContext context) async {
    emit(const PhoneState.resend());

    final params = VerificationParams(
      mobile: phone.mobileNumber,
      dialCode: phone.plusDialCode,
    );

    (await _resendCodeUC(params)).fold(
      (error) {
        error.message.showSnackBar();
        emit(PhoneState.failed());
      },
      (response) {
        resendTimer.start();
        response.message.showToast();
        emit(PhoneState.success());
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
      resendTimer.stop();
      await _verifyUser(context);
    }
  }

  Future<void> _verifyUser(BuildContext context) async {
    emit(const PhoneState.loading());

    final params = VerificationParams(
      mobile: phone.mobileNumber,
      dialCode: phone.plusDialCode,
      otp: verificationCode.text.trim(),
    );

    (await _verifyCodeUC(params)).fold(
      (error) {
        error.message.showSnackBar();
        emit(PhoneState.failed());
      },
      (response) {
        response.message.showToast();
        emit(PhoneState.success());

        if (response.token.isNotEmpty) {
          context.read<AuthCubit>().init();
        } else if (response.hash.isNotEmpty) {
          final params = VerificationParams(
            mobile: phone.mobileNumber,
            dialCode: phone.dialCode,
            hash: response.hash,
          );

          ResetPasswordRoute($extra: params).pushReplacement(context);
        } else {
          LoginRoute().go(context);
        }
      },
    );
  }
}

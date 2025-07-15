import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'phone_cubit.freezed.dart';

part 'phone_state.dart';

class PhoneCubit extends Cubit<PhoneState> {
  PhoneCubit(
    this._signupUC,
    this._socialSignupUC,
    this._resendCodeUC,
    this._verifyCodeUC,
    this._validateCodeUC,
    this._forgotPasswordUC,
  ) : super(const PhoneState.initial());

  final formKey = GlobalKey<FormState>();

  final SignupUC _signupUC;
  final SocialSignupUC _socialSignupUC;
  final ResendCodeUC _resendCodeUC;
  final VerifyCodeUC _verifyCodeUC;
  final ValidateCodeUC _validateCodeUC;
  final ForgotPasswordUC _forgotPasswordUC;

  final phone = MobileController();
  final verificationCode = TextEditingController();

  final resendTimer = CountdownTimer(initialSeconds: 30);

  void init(BuildContext context) {
    if (context.routeName == RoutesNames.phoneVerify) {
      final extras = context.getExtras<VerificationParams>();

      if (extras != null && extras.mobile.isNotEmpty) {
        phone.mobileNumber = extras.mobile;
        phone.updateByDialCode(extras.dialCode);

        resendTimer.start();
      }
    }
  }

  void onSendVerificationCode(BuildContext context) {
    if ((formKey.currentState?.validate() ?? false)) {
      final extras = context.getExtras<RegisterParams>();
      if (extras != null) {
        if (extras.socialAuth) {
          final params = VerificationParams(
            mobile: phone.mobileNumber,
            dialCode: phone.plusDialCode,
            email: extras.email,
          );

          _registerSocialUser(context, params);
        } else {
          final params = extras.copyWith(
            mobile: phone.mobileNumber,
            countryDialCode: phone.plusDialCode,
          );

          _registerUser(context, params);
        }
      } else {
        final params = VerificationParams(
          mobile: phone.mobileNumber,
          dialCode: phone.plusDialCode,
        );

        _forgotPassword(context, params);
      }
    }
  }

  Future<void> _registerSocialUser(
    BuildContext context,
    VerificationParams params,
  ) async {
    emit(const PhoneState.loading());

    (await _socialSignupUC(params)).fold(
      (error) {
        error.message.showSnackBar();
        emit(PhoneState.failed());
      },
      (response) {
        response.message.showToast();
        emit(PhoneState.success());
        PhoneVerifyRoute($extra: params).push<void>(context);
      },
    );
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
          forgotPassword: true,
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
      final extras = context.getExtras<VerificationParams>();

      final params = VerificationParams(
        mobile: phone.mobileNumber,
        dialCode: phone.plusDialCode,
        otp: verificationCode.text.trim(),
      );

      if (extras?.forgotPassword ?? false) {
        await _validateOTP(context, params);
      } else {
        await _verifyUser(context, params);
      }
    }
  }

  Future<void> _verifyUser(
    BuildContext context,
    VerificationParams params,
  ) async {
    emit(const PhoneState.loading());

    (await _verifyCodeUC(params)).fold(
      (error) {
        error.message.showSnackBar();
        emit(PhoneState.failed());
      },
      (response) async {
        response.message.showToast();
        emit(PhoneState.success());
        if (response.token.isNotEmpty) {
          context.read<ProfileCubit>().getProfile();
          await context.read<AuthCubit>().init();
        } else {
          LoginRoute().go(context);
        }
      },
    );
  }

  Future<void> _validateOTP(
    BuildContext context,
    VerificationParams bodyParams,
  ) async {
    emit(const PhoneState.loading());

    (await _validateCodeUC(bodyParams)).fold(
      (error) {
        error.message.showSnackBar();
        emit(PhoneState.failed());
      },
      (response) {
        response.message.showToast();
        emit(PhoneState.success());

        final params = bodyParams.copyWith(
          hash: response.data?.hash,
          otp: null,
        );

        ResetPasswordRoute($extra: params).pushReplacement(context);
      },
    );
  }
}

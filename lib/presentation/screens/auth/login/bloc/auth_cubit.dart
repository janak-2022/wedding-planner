import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'auth_cubit.freezed.dart';
part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._authUc, this._loginUc, this._socialLoginUC, this._authManager)
    : super(const AuthState.initial());

  final AuthUC _authUc;
  final LoginUC _loginUc;
  final SocialLoginUC _socialLoginUC;
  final SocialAuthManager _authManager;

  final formKey = GlobalKey<FormState>();

  final email = TextEditingController();

  final phone = MobileController();
  final password = TextEditingController();
  final invitationCode = TextEditingController();
  final referralCode = TextEditingController();

  final rememberMe = ValueNotifier(false);

  final isPhoneSelected = ValueNotifier<bool>(true);

  /*final isAgreeToGDPR = ValueNotifier(false);*/

  bool isLoading(BuildContext context) {
    return state.maybeWhen(
      loading: () => true,
      orElse: () {
        final cubit = context.read<ProfileCubit>();
        return cubit.state.maybeWhen(loading: () => true, orElse: () => false);
      },
    );
  }

  void cleanFields() {
    phone.updateCountry(country: CountryItem.defaultCountry());
    phone.mobileNumber = '';
    email.text = '';
    password.text = '';
  }

  void clearInvitation() {
    invitationCode.clear();
    referralCode.clear();
  }

  Future<void> init() async {
    emit(const AuthState.loading());
    (await _authUc()).fold(
      (error) => emit(AuthState.failed()),
      (response) {
        if (response.isAuthenticated) {
          emit(AuthState.success());
        } else {
          emit(AuthState.failed(initial: response));
        }
      },
    );
  }

  Future<void> initParams(BuildContext context) async {
    final params = await _loginUc.getLoginParams();

    email.text = params.email ?? '';
    password.text = params.password;
    phone.updateByDialCode(params.countryDialCode);
    phone.mobileNumber = params.mobile ?? '';

    isPhoneSelected.value = email.text.isEmpty;

    rememberMe.value = params.rememberMe;
  }

  Future<void> onAuthInitialUpdated(InitialData data) async {
    emit(AuthState.failed(initial: data));
  }

  Future<void> login(
    BuildContext context, {
    AuthType type = AuthType.normal,
  }) async {
    if (formKey.currentState?.validate() ?? false) {
      /*if (!isAgreeToGDPR.value) {
        context.strings.erGDPRSelect.showSnackBar();
        return;
      }*/

      emit(AuthState.loading());

      final params = LoginParams(
        password: password.text.trim(),
        rememberMe: rememberMe.value,
        inviteCode: invitationCode.text.trim(),
      );

      final body = isPhoneSelected.value
          ? params.copyWith(
              mobile: phone.mobileNumber,
              countryDialCode: phone.plusDialCode,
            )
          : params.copyWith(email: email.text.trim());

      (await _loginUc(body)).fold(
        (error) {
          emit(AuthState.failed());
          if (error is ApiFailure && !(error.body?.isVerified ?? true)) {
            clearInvitation();
            error.message.showToast();

            final params = VerificationParams(
              mobile: phone.mobileNumber,
              dialCode: phone.dialCode,
            );

            PhoneVerifyRoute($extra: params).push<bool>(context);
          } else {
            error.message.showSnackBar();
          }
        },
        (response) async {
          clearInvitation();
          response.message.showToast();
          emit(AuthState.success());
        },
      );
    }
  }

  Future<void> onSocialAuth(
    BuildContext context, {
    required AuthType type,
  }) async {
    try {
      if (type == AuthType.facebook) {
        final data = await _authManager.signInWithFacebook();
        logger.fine(data);
        socialLogin(context, type: type, data: data);
      } else if (type == AuthType.google) {
        final data = await _authManager.signInWithGoogle();
        logger.fine(data);
        socialLogin(context, type: type, data: data);
      } else if (type == AuthType.apple) {
        final data = await _authManager.signInWithApple();
        logger.fine(data);
        socialLogin(context, type: type, data: data);
      }
    } catch (e, st) {
      logger.severe(e, st);
    }
  }

  String _getUserName(BuildContext context, String? name) {
    if (name?.isNotEmpty ?? false) {
      return name ?? context.strings.weddingUser;
    } else {
      return context.strings.weddingUser;
    }
  }

  String _getUserEmail(UserCredential data) {
    final email = data.user?.email;
    if (email != null && email.isNotEmpty) {
      return email;
    }

    final profileEmail = data.additionalUserInfo?.profile?['email'];
    if (profileEmail is String && profileEmail.isNotEmpty) {
      return profileEmail;
    }

    return '';
  }

  Future<void> socialLogin(
    BuildContext context, {
    required UserCredential data,
    required AuthType type,
  }) async {
    emit(AuthState.loading());

    final email = _getUserEmail(data);

    logger.fine(data);

    final params = SocialParams(
      name: _getUserName(context, data.user?.displayName),
      email: email,
      token: data.credential?.accessToken ?? '',
      type: type,
      inviteCode: invitationCode.text.trim(),
      referralCode: referralCode.text.trim(),
    );

    (await _socialLoginUC(params)).fold(
      (error) {
        emit(AuthState.failed());
        if (error is ApiFailure && !(error.body?.isVerified ?? true)) {
          clearInvitation();
          final body = RegisterParams(socialAuth: true, email: params.email);
          PhoneNumberRoute($extra: body).push<void>(context);
        } else {
          error.message.showSnackBar();
        }
      },
      (response) async {
        clearInvitation();
        if (response.status == 201) {
          emit(AuthState.failed());
          final body = RegisterParams(socialAuth: true, email: params.email);
          PhoneNumberRoute($extra: body).push<void>(context);
        } else {
          response.message.showToast();
          emit(AuthState.success());
        }
      },
    );
  }

  Future<void> logout() async {
    emit(const AuthState.failed());
  }
}

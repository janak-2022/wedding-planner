import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'auth_cubit.freezed.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._authUc, this._loginUc) : super(const AuthState.initial());

  final AuthUC _authUc;
  final LoginUC _loginUc;

  final formKey = GlobalKey<FormState>();

  final phone = MobileController(
    CountryItem.defaultCountry(),
    initialNumber: '7656789068',
  );
  final email = TextEditingController();
  final password = TextEditingController(text: 'Admin@1234');

  final isPhoneSelected = ValueNotifier<bool>(true);

  bool isLoading(BuildContext context) {
    return state.maybeWhen(
      authenticating: () => true,
      orElse: () {
        final cubit = context.read<ProfileCubit>();
        return cubit.state.maybeWhen(loading: () => true, orElse: () => false);
      },
    );
  }

  void init() => _onCheckAuthentication();

  Future<void> _onCheckAuthentication() async {
    (await _authUc()).fold((error) => emit(AuthState.failed()), (response) {
      logger.fine('AuthCubit: _onCheckAuthentication: $response');
      if (response.isAuthenticated) {
        emit(AuthState.success());
      } else {
        emit(AuthState.failed(initial: response));
      }
    });
  }

  Future<void> onAuthInitialUpdated(InitialData data) async {
    emit(AuthState.failed(initial: data));
  }

  Future<void> login(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      emit(AuthState.loading());

      final params =
          isPhoneSelected.value
              ? LoginParams(
                mobile: phone.mobileNumber,
                countryDialCode: phone.plusDialCode,
                password: password.text.trim(),
              )
              : LoginParams(
                email: email.text.trim(),
                password: password.text.trim(),
              );

      (await _loginUc(params)).fold(
        (error) {
          emit(AuthState.failed());
          if (error is ApiFailure && !(error.body?.isVerified ?? true)) {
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
          response.message.showToast();
          emit(AuthState.success());
        },
      );
    }
  }

  Future<void> logout() async {
    emit(const AuthState.failed());
  }
}

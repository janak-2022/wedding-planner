import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'profile_cubit.freezed.dart';
part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._logoutUc, this._getProfileUC, this._getLocalProfileUC, this._authManager)
    : super(const ProfileState.initial());

  final LogoutUC _logoutUc;
  final GetProfileUC _getProfileUC;
  final GetLocalProfileUC _getLocalProfileUC;
  final SocialAuthManager _authManager;

  Future<void> initProfile() async {
    emit(ProfileState.loading());
    (await _getLocalProfileUC()).fold((error) {
      error.message.showSnackBar();
      emit(ProfileState.failed(error.message));
    }, (response) => emit(ProfileState.success(response)));
  }

  Future<void> getProfile() async {
    emit(ProfileState.loading());
    (await _getProfileUC()).fold(
      (error) {
        error.message.showSnackBar();
        emit(ProfileState.failed(error.message));
      },
      (response) {
        emit(ProfileState.success(response));
      },
    );
  }

  Future<void> refresh() async {
    emit(ProfileState.refresh());

    (await _getProfileUC()).fold(
      (error) {
        error.message.showSnackBar();
        emit(ProfileState.failed(error.message));
      },
      (response) {
        emit(ProfileState.success(response));
      },
    );
  }

  Future<void> onLogout(BuildContext context) async {
    final result = await showLogoutDialog(context);

    if (result ?? false) {
      LoadingDialog(context).show(cancelable: false);

      await _authManager.signOut();

      (await _logoutUc()).fold(
        (error) {
          LoadingDialog(context).hide();
          emit(ProfileState.initial());
          context.read<ThemeCubit>().changeTheme(ThemeType.green);
          context.read<AuthCubit>().logout();
        },
        (response) {
          LoadingDialog(context).hide();
          emit(ProfileState.initial());
          context.read<ThemeCubit>().changeTheme(ThemeType.green);
          context.read<AuthCubit>().logout();
        },
      );
    }
  }

  void emitInitial() {
    if(!(state is _Initial)){
      emit(const ProfileState.initial());
    }
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'profile_cubit.freezed.dart';
part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(
    this._logoutUc,
    this._getProfileUC,
    this._deleteAccountUC,
    this._getLocalProfileUC,
    this._authManager,
  ) : super(const ProfileState.initial());

  final LogoutUC _logoutUc;
  final GetProfileUC _getProfileUC;
  final DeleteAccountUC _deleteAccountUC;
  final GetLocalProfileUC _getLocalProfileUC;
  final SocialAuthManager _authManager;

  final name = TextEditingController();
  final phone = MobileController();
  final email = TextEditingController();
  final partnerName1 = TextEditingController();
  final partnerName2 = TextEditingController();
  final partnerType1 = ValueNotifier<RoleItem?>(null);
  final partnerType2 = ValueNotifier<RoleItem?>(null);
  final date = ValueNotifier<DateTime?>(null);
  final year = ValueNotifier<String?>(null);
  final season = ValueNotifier<String?>(null);
  final day = ValueNotifier<String?>(null);

  Future<void> initProfile() async {
    emit(ProfileState.loading());
    (await _getLocalProfileUC()).fold(
      (error) => emit(ProfileState.failed(error.message)),
      (response) {
        _onLoadProfileData(response);
        emit(ProfileState.success(response));
      },
    );
  }

  Future<void> getProfile() async {
    emit(ProfileState.loading());
    (await _getProfileUC()).fold(
      (error) => initProfile(),
      (response) {
        _onLoadProfileData(response);
        emit(ProfileState.success(response));
      },
    );
  }

  Future<void> refresh() async {
    emit(ProfileState.refresh());

    (await _getProfileUC()).fold(
      (error) => initProfile(),
      (response) {
        _onLoadProfileData(response);
        emit(ProfileState.success(response));
      },
    );
  }

  void _onLoadProfileData(UserProfile data) {
    name.text = data.name;

    phone.mobileNumber = data.mobile;
    phone.updateByDialCode(data.countryDialCode);

    email.text = data.email;
    /*partnerName1.text = data.partnerName1;
    partnerName2.text = data.partnerName2;
    partnerType1.value = data.partnerType1;
    partnerType2.value = data.partnerType2;
    date.value = data.weddingDate;
    year.value = data.weddingYear;
    season.value = data.weddingSeason;
    day.value = data.weddingDay;*/
  }

  void onUpdateSettings(BuildContext context, {required UserProfile data}) {
    emit(ProfileState.success(data));
  }

  Future<void> onLogout(BuildContext context) async {
    final result = await showLogoutDialog(context);

    if (result ?? false) {
      LoadingDialog(context).show(cancelable: false);

      (await _logoutUc()).fold(
        (error) {
          LoadingDialog(context).hide();
          onPerformLogout(context);
        },
        (response) {
          LoadingDialog(context).hide();
          onPerformLogout(context);
        },
      );
    }
  }

  Future<void> onPerformLogout(BuildContext context) async {
    await _authManager.signOut();
    if (!(state is _Initial)) {
      emit(ProfileState.initial());
    }
    context.read<ThemeCubit>().changeTheme(ThemeType.green);
    context.read<AuthCubit>().init();
  }

  Future<void> onDeleteAccount(BuildContext context) async {
    final result = await showDeleteAccountDialog(context);

    if (result ?? false) {
      LoadingDialog(context).show(cancelable: false);

      (await _deleteAccountUC()).fold(
        (error) {
          LoadingDialog(context).hide();
          onPerformLogout(context);
        },
        (response) {
          LoadingDialog(context).hide();
          onPerformLogout(context);
        },
      );
    }
  }
}

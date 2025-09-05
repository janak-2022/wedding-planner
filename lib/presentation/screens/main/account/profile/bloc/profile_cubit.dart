import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'profile_cubit.freezed.dart';
part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(
    this._logoutUc,
    this._getProfileUC,
    this._updateProfileUC,
    this._deleteAccountUC,
    this._getLocalProfileUC,
    this._authManager,
    this._widgetService,
  ) : super(const ProfileState.initial());

  final LogoutUC _logoutUc;
  final GetProfileUC _getProfileUC;
  final UpdateProfileUC _updateProfileUC;
  final DeleteAccountUC _deleteAccountUC;
  final GetLocalProfileUC _getLocalProfileUC;
  final SocialAuthManager _authManager;
  final WidgetService _widgetService;

  final name = TextEditingController();
  final phone = MobileController();
  final email = TextEditingController();
  final partnerName1 = TextEditingController();
  final partnerName2 = TextEditingController();
  final partnerType1 = ValueNotifier<PartnerType?>(null);
  final partnerType2 = ValueNotifier<PartnerType?>(null);
  final date = ValueNotifier<DateTime?>(null);
  final year = ValueNotifier<int?>(null);
  final season = ValueNotifier<WeddingSeason?>(null);
  final day = ValueNotifier<WeddingDay?>(null);

  final allNotifications = ValueNotifier<bool>(false);
  final emailNotifications = ValueNotifier<bool>(false);
  final newsletterNotifications = ValueNotifier<bool>(false);
  final upcomingEventNotifications = ValueNotifier<bool>(false);
  final dueDateNotifications = ValueNotifier<bool>(false);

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

  void invalidateProfile() {
    final data = state.maybeWhen(success: (data) => data, orElse: () => null);
    if (data != null) {
      emit(ProfileState.loading());
      Future.microtask(() => emit(ProfileState.success(data.copyWith())));
    }
  }

  Future<void> getProfile() async {
    emit(ProfileState.loading());
    (await _getProfileUC()).fold(
      (error) {
        if (error.statusCode == 401) {
          emit(ProfileState.initial());
        } else {
          initProfile();
        }
      },
      (response) {
        _onLoadProfileData(response);
        emit(ProfileState.success(response));
      },
    );
  }

  Future<void> refresh() async {
    emit(ProfileState.refresh());

    (await _getProfileUC()).fold(
      (error) {
        if (error.statusCode == 401) {
          emit(ProfileState.initial());
        } else {
          initProfile();
        }
      },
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

    partnerType1.value = data.wedding?.partner1;
    partnerType2.value = data.wedding?.partner2;
    partnerName1.text = data.wedding?.partner1Name ?? '';
    partnerName2.text = data.wedding?.partner2Name ?? '';

    date.value = data.wedding?.weddingDate;
    year.value = data.wedding?.marriageYear;
    season.value = data.wedding?.season;

    day.value = data.wedding?.days;

    allNotifications.value = data.notification.allNotifications;
    emailNotifications.value = data.notification.emailNotification;
    newsletterNotifications.value = data.notification.newsLetterNotification;
    upcomingEventNotifications.value = data.notification.eventNotification;
    dueDateNotifications.value = data.notification.dueDateNotification;
  }

  Future<void> onUpdateProfile(BuildContext context, UserProfile data) async {
    emit(ProfileState.submit());

    final partner1Name = partnerName1.text.trim();
    final partner2Name = partnerName2.text.trim();

    final params = data.copyWith(
      name: name.text,
      wedding: data.wedding?.copyWith(
        partner1: partnerType1.value,
        partner2: partnerType2.value,
        partner1Name: partner1Name.isNotEmpty ? partner1Name : null,
        partner2Name: partner2Name.isNotEmpty ? partner2Name : null,
        weddingDate: date.value,
        marriageYear: year.value,
        season: season.value,
        days: day.value,
      ),
    );

    (await _updateProfileUC(params.params)).fold(
      (error) {
        error.message.showToast();
        emit(ProfileState.success(data));
      },
      (response) {
        emit(ProfileState.success(response));
        context.pop();
      },
    );
  }

  Future<void> onUpdateSettings(BuildContext context, UserProfile data) async {
    LoadingDialog(context).show(cancelable: false);

    (await _updateProfileUC(data.params)).fold(
      (error) {
        LoadingDialog(context).hide();
        emit(ProfileState.failed(error.message));
      },
      (response) {
        LoadingDialog(context).hide();
        emit(ProfileState.success(response));
      },
    );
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
    await _widgetService.clearCountdown();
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

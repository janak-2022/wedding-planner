import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:share_plus/share_plus.dart';

part 'home_cubit.freezed.dart';
part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._getHomeUC, this._widgetService)
    : super(const HomeState.initial());

  final GetHomeUC _getHomeUC;
  final WidgetService _widgetService;

  void init(BuildContext context) => _getHomePage();

  Future<void> refresh() async => _getHomePage(refresh: true);

  Future<void> _getHomePage({bool refresh = false}) async {
    emit(refresh ? HomeState.refresh() : HomeState.loading());

    (await _getHomeUC()).fold(
      (error) => emit(HomeState.failed()),
      (response) async {
        await _widgetService.updateDefault(response.data?.countdown);
        emit(HomeState.success(response.data ?? HomeData()));
      },
    );
  }

  Future<void> onSendInvitation(
    BuildContext context,
    String name,
    String inviteCode,
  ) async {
    if (inviteCode.isNotEmpty) {
      final result = await ShareHelper.instance.invite(name, inviteCode);
      if (result.status == ShareResultStatus.success) {
        context.strings.inviteSent.showToast();
      }
    }
  }

  Future<void> onCountdownDetails(BuildContext context, HomeData data) async {
    if (data.countdown != null) {
      CreateCountdownRoute(
        $extra: data.countdown,
      ).push<Countdown>(context).then((result) {
        if (result != null) {
          emit(HomeState.success(data.copyWith(countdown: result)));
        }
      });
    } else {
      ProfileRoute().push<void>(context);
    }
  }
}

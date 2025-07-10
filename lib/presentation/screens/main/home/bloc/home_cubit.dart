import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'home_cubit.freezed.dart';
part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._getHomeUC) : super(const HomeState.initial());

  final GetHomeUC _getHomeUC;

  void init(BuildContext context) => _getHomePage();

  Future<void> _getHomePage() async {
    emit(HomeState.loading());

    (await _getHomeUC()).fold(
      (error) {
        emit(HomeState.failed());
      },
      (response) {
        emit(HomeState.success());
      },
    );
  }
}

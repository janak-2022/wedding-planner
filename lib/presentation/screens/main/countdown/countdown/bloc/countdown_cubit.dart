import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'countdown_cubit.freezed.dart';
part 'countdown_state.dart';

class CountdownCubit extends Cubit<CountdownState> {
  CountdownCubit(this._getCountdownsUC) : super(const CountdownState.initial());

  final GetCountdownsUC _getCountdownsUC;

  Future<void> onCountDownTap(BuildContext context) async {
    await CreateCountdownRoute().push<dynamic>(context);
  }
}

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'currency_cubit.freezed.dart';

part 'currency_state.dart';

class CurrencyCubit extends Cubit<CurrencyState> {
  CurrencyCubit(this._setLanguageCurrencyUC)
    : super(const CurrencyState.initial());

  final SetLanguageCurrencyUC _setLanguageCurrencyUC;

  final language = ValueNotifier<Language?>(null);
}

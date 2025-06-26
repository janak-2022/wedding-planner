import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'currency_cubit.freezed.dart';
part 'currency_state.dart';

class CurrencyCubit extends Cubit<CurrencyState> {
  CurrencyCubit(this._setLanguageCurrencyUC)
    : super(const CurrencyState.initial());

  final SetLanguageCurrencyUC _setLanguageCurrencyUC;

  final formKey = GlobalKey<FormState>();

  final language = ValueNotifier<Language>(Language.german);
  final currency = ValueNotifier<Currency>(Currency.eur);

  Future<void> onSavePreferences(BuildContext context) async {
    final cubit = context.read<LocaleCubit>();

    if (formKey.currentState?.validate() ?? false) {
      emit(const CurrencyState.loading());

      await cubit.changeLocale(context, language.value);

      final params = LanguageAndCurrency(
        language: language.value,
        currency: currency.value,
      );

      (await _setLanguageCurrencyUC(params)).fold(
        (error) => emit(const CurrencyState.failed()),
        (response) {
          emit(const CurrencyState.success());
          context.read<AuthCubit>().onAuthInitialUpdated(response);
        },
      );
    }
  }
}

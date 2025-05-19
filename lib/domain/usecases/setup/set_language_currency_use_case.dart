import 'package:perfect_wedding_planner/index.dart';

class SetLanguageCurrencyUC
    extends UseCaseWithParams<InitialData, LanguageAndCurrency> {
  const SetLanguageCurrencyUC(this._repository);

  final AuthRepository _repository;

  @override
  ResultFuture<InitialData> call(LanguageAndCurrency params) =>
      _repository.setLanguageAndCurrency(params);
}

import 'package:perfect_wedding_planner/index.dart';

class GetLanguageCurrencyUC extends UseCaseWithoutParams<LanguageAndCurrency> {
  const GetLanguageCurrencyUC(this._repository);

  final AuthRepository _repository;

  @override
  ResultFuture<LanguageAndCurrency> call() =>
      _repository.getLanguageAndCurrency();
}

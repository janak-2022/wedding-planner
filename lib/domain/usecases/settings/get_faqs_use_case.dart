import 'package:perfect_wedding_planner/index.dart';

class GetFaqsUC extends UseCaseWithParams<List<Faqs>, PaginationParams> {
  const GetFaqsUC(this._repository);

  final SettingsRepository _repository;

  @override
  ResultFuture<List<Faqs>> call(PaginationParams params) =>
      _repository.getFaqs(params);
}

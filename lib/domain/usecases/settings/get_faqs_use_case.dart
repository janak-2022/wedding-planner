import 'package:perfect_wedding_planner/index.dart';

class GetFaqsUC extends UseCaseWithoutParams<List<FaqsCategory>> {
  const GetFaqsUC(this._repository);

  final SettingsRepository _repository;

  @override
  ResultFuture<List<FaqsCategory>> call() => _repository.getFaqs();
}

import 'package:perfect_wedding_planner/index.dart';

class GetWeddingQuestionsUC
    extends UseCaseWithoutParams<List<WeddingQuestion>> {
  const GetWeddingQuestionsUC(this._repository);

  final WeddingRepository _repository;

  @override
  ResultFuture<List<WeddingQuestion>> call() =>
      _repository.getWeddingQuestions();
}

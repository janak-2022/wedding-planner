import 'package:perfect_wedding_planner/index.dart';

class SetIntroductionUC extends UseCaseWithoutParams<InitialData> {
  const SetIntroductionUC(this._repository);

  final AuthRepository _repository;

  @override
  ResultFuture<InitialData> call() => _repository.setIntroduction();
}

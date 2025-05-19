import 'package:perfect_wedding_planner/index.dart';

class SetIntroductionUseCase extends UseCaseWithoutParams<InitialData> {
  const SetIntroductionUseCase(this._repository);

  final AuthRepository _repository;

  @override
  ResultFuture<InitialData> call() => _repository.setIntroduction();
}

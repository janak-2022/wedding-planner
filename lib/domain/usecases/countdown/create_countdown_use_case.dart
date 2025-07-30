import 'package:perfect_wedding_planner/index.dart';

class CreateCountdownUC
    extends UseCaseWithParams<GenericResponse<Countdown>, CountdownParams> {
  const CreateCountdownUC(this._repository);

  final CountdownRepository _repository;

  @override
  ResultFuture<GenericResponse<Countdown>> call(CountdownParams param) =>
      _repository.createCountdown(param);
}

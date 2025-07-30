import 'package:perfect_wedding_planner/index.dart';

class UpdateCountdownUC
    extends UseCaseWithParams<GenericResponse<Countdown>, CountdownParams> {
  const UpdateCountdownUC(this._repository);

  final CountdownRepository _repository;

  @override
  ResultFuture<GenericResponse<Countdown>> call(CountdownParams param) =>
      _repository.updateCountdown(param);
}

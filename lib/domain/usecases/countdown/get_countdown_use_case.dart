import 'package:perfect_wedding_planner/index.dart';

class GetCountdownUC
    extends UseCaseWithParams<GenericResponse<Countdown>, String> {
  const GetCountdownUC(this._repository);

  final CountdownRepository _repository;

  @override
  ResultFuture<GenericResponse<Countdown>> call(String params) =>
      _repository.getCountdown(params);
}

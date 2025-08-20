import 'package:perfect_wedding_planner/index.dart';

class ResetGuestsUC extends UseCaseWithoutParams<BaseResponse> {
  const ResetGuestsUC(this._repository);

  final GuestRepository _repository;

  @override
  ResultFuture<BaseResponse> call() => _repository.resetGuests();
}

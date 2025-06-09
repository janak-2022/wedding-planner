import 'package:perfect_wedding_planner/index.dart';

class MoveGuestsUC extends UseCaseWithParams<BaseResponse, GuestMoveParams> {
  const MoveGuestsUC(this._repository);

  final GuestRepository _repository;

  @override
  ResultFuture<BaseResponse> call(GuestMoveParams params) =>
      _repository.moveGuests(params);
}

import 'package:perfect_wedding_planner/index.dart';

class MoveGuestsUC extends UseCaseWithParams<BaseResponse, MoveDeleteParams> {
  const MoveGuestsUC(this._repository);

  final GuestRepository _repository;

  @override
  ResultFuture<BaseResponse> call(MoveDeleteParams params) =>
      _repository.moveGuests(params);
}

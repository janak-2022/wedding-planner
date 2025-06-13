import 'package:perfect_wedding_planner/index.dart';

class DeleteGuestsUC extends UseCaseWithParams<BaseResponse, MoveDeleteParams> {
  const DeleteGuestsUC(this._repository);

  final GuestRepository _repository;

  @override
  ResultFuture<BaseResponse> call(MoveDeleteParams params) =>
      _repository.deleteGuests(params);
}

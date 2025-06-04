import 'package:perfect_wedding_planner/index.dart';

class DeleteGuestUC extends UseCaseWithParams<BaseResponse, String> {
  const DeleteGuestUC(this._repository);

  final GuestRepository _repository;

  @override
  ResultFuture<BaseResponse> call(String params) =>
      _repository.deleteGuest(params);
}

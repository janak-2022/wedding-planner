import 'package:perfect_wedding_planner/index.dart';

class GetGiftsUC extends UseCaseWithoutParams<GiftResponse?> {
  const GetGiftsUC(this._repository);

  final GuestRepository _repository;

  @override
  ResultFuture<GiftResponse?> call() => _repository.getGifts();
}

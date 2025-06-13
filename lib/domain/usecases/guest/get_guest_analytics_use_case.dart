import 'package:perfect_wedding_planner/index.dart';

class GetGuestAnalyticsUC extends UseCaseWithoutParams<GuestAnalytics> {
  const GetGuestAnalyticsUC(this._repository);

  final GuestRepository _repository;

  @override
  ResultFuture<GuestAnalytics> call() => _repository.getAnalytics();
}

import 'package:perfect_wedding_planner/index.dart';

class GetGuestAnalyticsUC
    extends UseCaseWithoutParams<GenericResponse<GuestAnalytics>> {
  const GetGuestAnalyticsUC(this._repository);

  final GuestRepository _repository;

  @override
  ResultFuture<GenericResponse<GuestAnalytics>> call() =>
      _repository.getGuestAnalytics();
}

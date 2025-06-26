import 'package:perfect_wedding_planner/index.dart';

class GetSupplierAnalyticsUC extends UseCaseWithoutParams<SupplierAnalytics> {
  const GetSupplierAnalyticsUC(this._repository);

  final SupplierRepository _repository;

  @override
  ResultFuture<SupplierAnalytics> call() => _repository.getAnalytics();
}

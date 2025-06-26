import 'package:perfect_wedding_planner/index.dart';

class GetCountsUC extends UseCaseWithParams<CountsData, SegmentType> {
  const GetCountsUC(this._repository);

  final MasterRepository _repository;

  @override
  ResultFuture<CountsData> call(SegmentType params) => _repository.getCounts(params);

  Future<CountsData> getGuestCounts() async {
    return (await call(SegmentType.guest)).fold((e) => CountsData(), (response) => response);
  }

  Future<CountsData> getChecklistCounts() async {
    return (await call(SegmentType.checklist)).fold((e) => CountsData(), (response) => response);
  }

  Future<CountsData> getBudgetCounts() async {
    return (await call(SegmentType.budget)).fold((e) => CountsData(), (response) => response);
  }

  Future<CountsData> getSupplierCounts() async {
    return (await call(SegmentType.supplier)).fold((e) => CountsData(), (response) => response);
  }
}

import 'package:perfect_wedding_planner/index.dart';

class GetHomeUC extends UseCaseWithoutParams<GenericResponse<HomeData>> {
  const GetHomeUC(this._repository);

  final HomeRepository _repository;

  @override
  ResultFuture<GenericResponse<HomeData>> call() => _repository.getHome();
}

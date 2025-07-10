import 'package:perfect_wedding_planner/index.dart';

class GetHomeUC extends UseCaseWithoutParams<GenericResponse<dynamic>> {
  const GetHomeUC(this._repository);

  final HomeRepository _repository;

  @override
  ResultFuture<GenericResponse<dynamic>> call() => _repository.getHome();
}

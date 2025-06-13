import 'package:perfect_wedding_planner/index.dart';

class GuestSearchUC
    extends UseCaseWithParams<GenericResponse<Search>, SearchParam> {
  const GuestSearchUC(this._repository);

  final GuestRepository _repository;

  @override
  ResultFuture<GenericResponse<Search>> call(SearchParam params) =>
      _repository.guestSearch(params);
}

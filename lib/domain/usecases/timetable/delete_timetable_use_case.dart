import 'package:perfect_wedding_planner/index.dart';

class DeleteTimelineUC extends UseCaseWithParams<BaseResponse, String> {
  const DeleteTimelineUC(this._repository);

  final TimetableRepository _repository;

  @override
  ResultFuture<BaseResponse> call(String params) =>
      _repository.deleteEvent(params);
}

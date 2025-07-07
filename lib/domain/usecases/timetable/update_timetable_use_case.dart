import 'package:perfect_wedding_planner/index.dart';

class UpdateTimetableUC
    extends UseCaseWithParams<GenericResponse<Timetable>, TimetableParams> {
  const UpdateTimetableUC(this._repository);

  final TimetableRepository _repository;

  @override
  ResultFuture<GenericResponse<Timetable>> call(TimetableParams param) =>
      _repository.updateTimetable(param);
}

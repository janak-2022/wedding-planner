import 'package:perfect_wedding_planner/index.dart';

class CreateTimetableUC
    extends UseCaseWithParams<GenericResponse<Timetable>, TimetableParams> {
  const CreateTimetableUC(this._repository);

  final TimetableRepository _repository;

  @override
  ResultFuture<GenericResponse<Timetable>> call(TimetableParams param) =>
      _repository.createTimetable(param);
}

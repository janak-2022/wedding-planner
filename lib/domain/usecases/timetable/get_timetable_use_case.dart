import 'package:perfect_wedding_planner/index.dart';

class GetTimetableUC extends UseCaseWithParams<GenericResponse<Timetable>, String> {
  const GetTimetableUC(this._repository);

  final TimetableRepository _repository;

  @override
  ResultFuture<GenericResponse<Timetable>> call(String params) =>
      _repository.getTimetableDetails(params);
}

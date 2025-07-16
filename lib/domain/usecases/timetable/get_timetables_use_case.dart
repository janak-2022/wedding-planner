import 'package:perfect_wedding_planner/index.dart';

class GetTimetablesUC
    extends UseCaseWithParams<List<Timetable>, PaginationParams> {
  const GetTimetablesUC(this._repository);

  final TimetableRepository _repository;

  @override
  ResultFuture<List<Timetable>> call(PaginationParams params) async {
    return await _repository.getTimetables(params);
  }
}

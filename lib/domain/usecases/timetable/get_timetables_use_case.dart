import 'package:perfect_wedding_planner/index.dart';

class GetTimetablesUC
    extends UseCaseWithParams<PaginationData<Timetable>, PaginationParams> {
  const GetTimetablesUC(this._repository);

  final TimetableRepository _repository;

  @override
  ResultFuture<PaginationData<Timetable>> call(PaginationParams params) async {
    return await _repository.getTimetablesPaginated(params);
  }
}

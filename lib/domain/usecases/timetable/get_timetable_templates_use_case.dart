import 'package:perfect_wedding_planner/index.dart';

class GetTimetableTemplatesUC
    extends UseCaseWithParams<List<Timetable>, PaginationParams> {
  const GetTimetableTemplatesUC(this._repository);

  final TimetableRepository _repository;

  @override
  ResultFuture<List<Timetable>> call(PaginationParams params) async {
    return await _repository.getTemplates(params);
  }
}

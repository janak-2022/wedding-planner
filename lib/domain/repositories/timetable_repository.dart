import 'package:perfect_wedding_planner/index.dart';

abstract interface class TimetableRepository {
  const TimetableRepository();

  ResultFuture<List<Timetable>> getTemplates(PaginationParams params);

  ResultFuture<List<Timetable>> getTimetables(PaginationParams params);

  ResultFuture<GenericResponse<Timetable>> createTimetable(
    TimetableParams params,
  );

  ResultFuture<GenericResponse<Timetable>> updateTimetable(
    TimetableParams params,
  );

  ResultFuture<BaseResponse> deleteEvent(String params);

  ResultFuture<GenericResponse<Timetable>> getTimetableDetails(String params);
}

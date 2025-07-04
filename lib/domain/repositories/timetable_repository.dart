import 'package:perfect_wedding_planner/index.dart';

abstract interface class TimetableRepository {
  const TimetableRepository();

  ResultFuture<List<Timetable>> getTimetables(PaginationParams params);

  ResultFuture<PaginationData<Timetable>> getTimetablesPaginated(
    PaginationParams params,
  );

  ResultFuture<GenericResponse<Timetable>> createTimetable(
    TimetableParams params,
  );

  ResultFuture<GenericResponse<Timetable>> getTimetableDetails(String params);
}

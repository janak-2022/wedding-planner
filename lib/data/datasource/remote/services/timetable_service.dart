import 'package:dio/dio.dart' hide Headers;
import 'package:perfect_wedding_planner/index.dart';
import 'package:retrofit/retrofit.dart';

part 'timetable_service.g.dart';

@RestApi()
abstract class TimetableService {
  factory TimetableService(Dio dio, {required String baseUrl}) =
      _TimetableService;

  @POST(epCreateTimetable)
  Future<HttpResponse<GenericResponse<FileUploadData>>> createTimetable(
    @Body() TimetableParams params,
  );

  @GET(epTimetableDetails)
  Future<HttpResponse<GenericResponse<Timetable>>> getTimetableDetails(
    @Path(pkId) String id,
  );

  @POST(epTimetables)
  Future<HttpResponse<GenericResponse<PaginationData<Timetable>>>>
  getTimetables(
    @Query(qkPage) int page,
    @Query(qkLimit) int limit,
    @Body() PaginationParams params,
  );
}

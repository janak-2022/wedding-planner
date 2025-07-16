import 'package:dio/dio.dart' hide Headers;
import 'package:perfect_wedding_planner/index.dart';
import 'package:retrofit/retrofit.dart';

part 'timetable_service.g.dart';

@RestApi()
abstract class TimetableService {
  factory TimetableService(Dio dio, {required String baseUrl}) =
      _TimetableService;

  @POST(epTimetableTemplates)
  Future<HttpResponse<GenericResponse<PaginationData<Timetable>>>> getTemplates(
    @Query(qkPage) int page,
    @Query(qkLimit) int limit,
    @Body() PaginationParams params,
  );

  @POST(epTimetables)
  Future<HttpResponse<GenericResponse<PaginationData<Timetable>>>>
  getTimetables(
    @Query(qkPage) int page,
    @Query(qkLimit) int limit,
    @Body() PaginationParams params,
  );

  @POST(epCreateTimetable)
  Future<HttpResponse<GenericResponse<FileUploadData>>> createTimetable(
    @Body() TimetableParams params,
  );

  @PUT(epTimetableDetails)
  Future<HttpResponse<GenericResponse<FileUploadData>>> updateTimetable(
    @Body() TimetableParams params,
    @Path(pkId) String id,
  );

  @DELETE(epTimetableDetails)
  Future<HttpResponse<BaseResponse>> deleteEvent(@Path(pkId) String id);

  @GET(epTimetableDetails)
  Future<HttpResponse<GenericResponse<Timetable>>> getTimetable(
    @Path(pkId) String id,
  );
}

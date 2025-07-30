import 'package:dio/dio.dart' hide Headers;
import 'package:perfect_wedding_planner/index.dart';
import 'package:retrofit/retrofit.dart';

part 'countdown_service.g.dart';

@RestApi()
abstract class CountdownService {
  factory CountdownService(Dio dio, {required String baseUrl}) =
      _CountdownService;

  @POST(epCountdowns)
  Future<HttpResponse<GenericResponse<PaginationData<Countdown>>>>
  getCountdowns(
    @Query(qkPage) int page,
    @Query(qkLimit) int limit,
    @Body() PaginationParams params,
  );

  @POST(epCreateCountdown)
  Future<HttpResponse<GenericResponse<FileUploadData>>> createCountdown(
    @Body() CountdownParams params,
  );

  @PUT(epCountdownDetails)
  Future<HttpResponse<GenericResponse<FileUploadData>>> updateCountdown(
    @Body() CountdownParams params,
    @Path(pkId) String id,
  );

  @DELETE(epCountdownDetails)
  Future<HttpResponse<BaseResponse>> deleteCountdown(@Path(pkId) String id);

  @GET(epCountdownDetails)
  Future<HttpResponse<GenericResponse<Countdown>>> getCountdown(
    @Path(pkId) String id,
  );
}

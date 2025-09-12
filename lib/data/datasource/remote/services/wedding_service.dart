import 'package:dio/dio.dart' hide Headers;
import 'package:perfect_wedding_planner/index.dart';
import 'package:retrofit/retrofit.dart';

part 'wedding_service.g.dart';

@RestApi()
abstract class WeddingService {
  factory WeddingService(Dio dio, {required String baseUrl}) = _WeddingService;

  @GET(epWeddingQuestions)
  Future<HttpResponse<GenericResponse<List<WeddingQuestion>>>> getQuestions();

  @POST(epWeddingCreate)
  Future<HttpResponse<GenericResponse<Wedding>>> createWedding(
    @Body() WeddingParams params,
  );

  @PUT(epWeddingDetails)
  Future<HttpResponse<BaseResponse>> updateWedding(
    @Body() WeddingParams params,
  );

  @GET(epWeddingDetails)
  Future<HttpResponse<GenericResponse<Wedding>>> getWeddingDetails();

  @GET(epWeddingUsers)
  Future<HttpResponse<GenericResponse<List<WeddingUsers>>>> getWeddingUsers();
}

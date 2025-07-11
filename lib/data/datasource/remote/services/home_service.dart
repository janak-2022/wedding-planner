import 'package:dio/dio.dart' hide Headers;
import 'package:perfect_wedding_planner/index.dart';
import 'package:retrofit/retrofit.dart';

part 'home_service.g.dart';

@RestApi()
abstract class HomeService {
  factory HomeService(Dio dio, {required String baseUrl}) = _HomeService;

  @GET(epHomes)
  Future<HttpResponse<GenericResponse<HomeData>>> getHome();
}

import 'package:dio/dio.dart' hide Headers;
import 'package:perfect_wedding_planner/index.dart';
import 'package:retrofit/retrofit.dart';

part 'blog_service.g.dart';

@RestApi()
abstract class BlogService {
  factory BlogService(Dio dio, {required String baseUrl}) = _BlogService;

  @POST(epBlogs)
  Future<HttpResponse<GenericResponse<PaginationData<Blog>>>> getBlogs(
    @Query(qkPage) int page,
    @Query(qkLimit) int limit,
    @Body() PaginationParams params,
  );

  @GET(epBlogDetails)
  Future<HttpResponse<GenericResponse<Blog>>> getBlog(@Path(pkId) String id);

  @POST(epUsefulInformation)
  Future<HttpResponse<GenericResponse<PaginationData<Blog>>>> getTips();

  @GET(epUsefulInformationDetails)
  Future<HttpResponse<GenericResponse<Blog>>> getTipsDetails(
    @Path(pkId) String id,
  );

  @PUT(epTipsFavourite)
  Future<HttpResponse<BaseResponse>> favourite(@Path(pkId) String id);
}

import 'package:dio/dio.dart' hide Headers;
import 'package:perfect_wedding_planner/index.dart';
import 'package:retrofit/retrofit.dart';

part 'settings_service.g.dart';

@RestApi()
abstract class SettingsService {
  factory SettingsService(Dio dio, {required String baseUrl}) =
      _SettingsService;

  @POST(epContactUs)
  Future<HttpResponse<GenericResponse<FileUploadData>>> contactUs(
    @Body() ContactUsParams params,
  );

  @POST(epFeedback)
  Future<HttpResponse<BaseResponse>> submitFeedback(
    @Body() FeedbackParams params,
  );

  @POST(epFeatureRequest)
  Future<HttpResponse<BaseResponse>> featureRequest(
    @Body() FeatureParams params,
  );

  @POST(epFaqs)
  Future<HttpResponse<GenericResponse<PaginationData<Faqs>>>> getFaqs(
    @Body() PaginationParams params,
  );
}

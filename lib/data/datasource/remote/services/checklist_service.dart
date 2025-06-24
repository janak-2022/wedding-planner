import 'package:dio/dio.dart' hide Headers;
import 'package:perfect_wedding_planner/index.dart';
import 'package:retrofit/retrofit.dart';

part 'checklist_service.g.dart';

@RestApi()
abstract class ChecklistService {
  factory ChecklistService(Dio dio, {required String baseUrl}) =
      _ChecklistService;

  @POST(epChecklists)
  Future<HttpResponse<GenericResponse<PaginationData<ChecklistGroup>>>>
  getChecklists(
    @Body() PaginationParams params,
  );

  @POST(epCreateChecklist)
  Future<HttpResponse<GenericResponse<FileUploadData>>> createChecklist(
    @Body() ChecklistParams params,
  );

  @PUT(epChecklistDetails)
  Future<HttpResponse<GenericResponse<FileUploadData>>> updateChecklist(
    @Path(pkId) String id,
    @Body() ChecklistParams params,
  );

  @GET(epChecklistDetails)
  Future<HttpResponse<GenericResponse<Checklist>>> getChecklistDetails(
    @Path(pkId) String id,
  );

  @POST(epChecklistAnalytics)
  Future<HttpResponse<GenericResponse<ChecklistAnalytics>>>
  getChecklistAnalytics(
    @Body() AnalyticsParams params,
  );

  @PATCH(epChecklistMove)
  Future<HttpResponse<BaseResponse>> moveCheckLists(
    @Body() MoveDeleteParams params,
  );

  @DELETE(epChecklistDelete)
  Future<HttpResponse<BaseResponse>> deleteCheckLists(
    @Body() MoveDeleteParams params,
  );

  @DELETE(epChecklistDetails)
  Future<HttpResponse<BaseResponse>> deleteChecklist(@Path(pkId) String id);

  @POST(epChecklistSearch)
  Future<HttpResponse<GenericResponse<PaginationData<Checklist>>>>
  searchCheckList(
    @Query(qkPage) int page,
    @Query(qkLimit) int limit,
    @Body() PaginationParams params,
  );
}

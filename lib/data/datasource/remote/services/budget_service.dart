import 'package:dio/dio.dart' hide Headers;
import 'package:perfect_wedding_planner/index.dart';
import 'package:retrofit/retrofit.dart';

part 'budget_service.g.dart';

@RestApi()
abstract class BudgetService {
  factory BudgetService(Dio dio, {required String baseUrl}) = _BudgetService;

  @POST(epCreateExpense)
  Future<HttpResponse<GenericResponse<FileUploadData>>> createExpanse(
    @Body() CreateExpenseParam params,
  );

  @PUT(epBudgetDetails)
  Future<HttpResponse<GenericResponse<FileUploadData>>> updateBudget(
    @Path(pkId) String id,
    @Body() CreateExpenseParam params,
  );

  @DELETE(epBudgetDetails)
  Future<HttpResponse<BaseResponse>> deleteBudget(@Path(pkId) String id);

  @GET(epBudgetDetails)
  Future<HttpResponse<GenericResponse<Budget>>> getBudgetDetails(
    @Path(pkId) String id,
  );

  @POST(epBudgets)
  Future<HttpResponse<GenericResponse<PaginationData<Budget>>>> getBudgets(
    @Body() PaginationParams params,
  );

  @POST(epBudgets)
  Future<HttpResponse<GenericResponse<PaginationData<BudgetGroup>>>> getBudgetGroups(
    @Body() PaginationParams params,
  );

  @PATCH(epBudgetMove)
  Future<HttpResponse<BaseResponse>> moveBudgets(
    @Body() MoveDeleteParams params,
  );

  @DELETE(epBudgetDelete)
  Future<HttpResponse<BaseResponse>> deleteBudgets(
    @Body() MoveDeleteParams params,
  );

  @POST(epBudgetAnalytics)
  Future<HttpResponse<GenericResponse<BudgetAnalytics>>> getBudgetAnalytics(
    @Body() AnalyticsParams params,
  );

  @POST(epBudgetSearch)
  Future<HttpResponse<GenericResponse<PaginationData<Budget>>>> searchBudget(
    @Query(qkPage) int page,
    @Query(qkLimit) int limit,
    @Body() PaginationParams params,
  );
}

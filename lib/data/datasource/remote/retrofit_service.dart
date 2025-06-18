import 'package:dio/dio.dart' hide Headers;
import 'package:perfect_wedding_planner/index.dart';
import 'package:retrofit/retrofit.dart';

part 'retrofit_service.g.dart';

@RestApi()
abstract class RetrofitService {
  factory RetrofitService(Dio dio, {required String baseUrl}) = _RetrofitService;

  @POST(epLogin)
  Future<HttpResponse<BaseResponse>> login(@Body() LoginParams params);

  @POST(epProfile)
  Future<HttpResponse<GenericResponse<UserProfile>>> getProfile();

  @POST(epSignUp)
  Future<HttpResponse<BaseResponse>> signup(@Body() RegisterParams params);

  @POST(epResendCode)
  Future<HttpResponse<BaseResponse>> resendCode(@Body() VerificationParams params);

  @POST(epVerifyCode)
  Future<HttpResponse<BaseResponse>> verifyCode(@Body() VerificationParams params);

  @POST(epValidateCode)
  Future<HttpResponse<GenericResponse<VerificationData>>> validateCode(
    @Body() VerificationParams params,
  );

  @POST(epForgotPassword)
  Future<HttpResponse<BaseResponse>> forgotPassword(@Body() VerificationParams params);

  @POST(epResetPassword)
  Future<HttpResponse<BaseResponse>> resetPassword(@Body() VerificationParams params);

  @POST(epWeddingCreate)
  Future<HttpResponse<BaseResponse>> createWedding(@Body() WeddingParams params);

  @PUT(epWeddingDetails)
  Future<HttpResponse<BaseResponse>> updateWedding(@Body() WeddingParams params);


  @GET(epWeddingDetails)
  Future<HttpResponse<GenericResponse<Wedding>>> getWeddingDetails();


  @POST(epTables)
  Future<HttpResponse<GenericResponse<PaginationData<DropDown>>>> getTables(
    @Body() PaginationParams params,
  );

  @POST(epTableCreate)
  Future<HttpResponse<GenericResponse<DropDown>>> createTable(@Body() DropDownParams params);

  @PUT(epTableUpdate)
  Future<HttpResponse<GenericResponse<DropDown>>> updateTable(
    @Path(pkId) String id,
    @Body() DropDownParams params,
  );

  @POST(epMenus)
  Future<HttpResponse<GenericResponse<PaginationData<DropDown>>>> getMenus(
    @Body() PaginationParams params,
  );

  @POST(epMenuCreate)
  Future<HttpResponse<GenericResponse<DropDown>>> createMenu(@Body() DropDownParams params);

  @PUT(epMenuUpdate)
  Future<HttpResponse<GenericResponse<DropDown>>> updateMenu(
    @Path(pkId) String id,
    @Body() DropDownParams params,
  );

  @POST(epEvents)
  Future<HttpResponse<GenericResponse<PaginationData<DropDown>>>> getEvent(
    @Body() PaginationParams params,
  );

  @POST(epEventCreate)
  Future<HttpResponse<GenericResponse<DropDown>>> createEvent(@Body() DropDownParams params);

  @PUT(epEventUpdate)
  Future<HttpResponse<GenericResponse<DropDown>>> updateEvent(
    @Path(pkId) String id,
    @Body() DropDownParams params,
  );

  @POST(epRelationships)
  Future<HttpResponse<GenericResponse<PaginationData<DropDown>>>> getRelationship(
    @Body() PaginationParams params,
  );

  @POST(epRelationshipCreate)
  Future<HttpResponse<GenericResponse<DropDown>>> createRelationship(@Body() DropDownParams params);

  @PUT(epRelationshipUpdate)
  Future<HttpResponse<GenericResponse<DropDown>>> updateRelationship(
    @Path(pkId) String id,
    @Body() DropDownParams params,
  );

  @POST(epAccommodations)
  Future<HttpResponse<GenericResponse<PaginationData<DropDown>>>> getAccommodation(
    @Body() PaginationParams params,
  );

  @POST(epAccommodationCreate)
  Future<HttpResponse<GenericResponse<DropDown>>> createAccommodation(
    @Body() DropDownParams params,
  );

  @PUT(epAccommodationUpdate)
  Future<HttpResponse<GenericResponse<DropDown>>> updateAccommodation(
    @Path(pkId) String id,
    @Body() DropDownParams params,
  );

  @POST(epTags)
  Future<HttpResponse<GenericResponse<PaginationData<DropDown>>>> getTag(
    @Body() PaginationParams params,
  );

  @POST(epTagCreate)
  Future<HttpResponse<GenericResponse<DropDown>>> createTag(@Body() DropDownParams params);

  @PUT(epTagUpdate)
  Future<HttpResponse<GenericResponse<DropDown>>> updateTag(
    @Path(pkId) String id,
    @Body() DropDownParams params,
  );

  @POST(epGuests)
  Future<HttpResponse<GenericResponse<PaginationData<GuestGroup>>>> getGuests(
    @Body() PaginationParams params,
  );

  @POST(epGuestCreate)
  Future<HttpResponse<GenericResponse<FileUploadData>>> createGuest(@Body() GuestParams params);

  @PUT(epGuestDetails)
  Future<HttpResponse<GenericResponse<FileUploadData>>> updateGuest(
    @Path(pkId) String id,
    @Body() GuestParams params,
  );

  @DELETE(epGuestDetails)
  Future<HttpResponse<BaseResponse>> deleteGuest(@Path(pkId) String id);

  @GET(epGuestDetails)
  Future<HttpResponse<GenericResponse<Guest>>> getGuestDetails(@Path(pkId) String id);

  @GET(epGuestAnalytics)
  Future<HttpResponse<GenericResponse<GuestAnalytics>>> getGuestAnalytics();

  @PATCH(epGuestMove)
  Future<HttpResponse<BaseResponse>> moveGuests(@Body() MoveDeleteParams params);

  @DELETE(epGuestDelete)
  Future<HttpResponse<BaseResponse>> deleteGuests(@Body() MoveDeleteParams params);

  @POST(epGuestSearch)
  Future<HttpResponse<GenericResponse<PaginationData<Guest>>>> searchGuest(
    @Query(qkPage) int page,
    @Query(qkLimit) int limit,
    @Body() PaginationParams params,
  );

  @POST(epCategories)
  Future<HttpResponse<GenericResponse<PaginationData<Category>>>> getCategory(
    @Body() PaginationParams params,
  );

  @POST(epCategoriesCreate)
  Future<HttpResponse<GenericResponse<Category>>> createCategory(@Body() Category params);

  @PUT(epCategoriesUpdate)
  Future<HttpResponse<GenericResponse<Category>>> updateCategory(
    @Path(pkId) String id,
    @Body() Category params,
  );

  @DELETE(epCategoriesUpdate)
  Future<HttpResponse<GenericResponse<Category>>> deleteCategory(@Path(pkId) String id);

  @GET(epWeddingUsers)
  Future<HttpResponse<GenericResponse<List<WeddingUsers>>>> getWeddingUsers();

  @POST(epChecklists)
  Future<HttpResponse<GenericResponse<PaginationData<ChecklistGroup>>>> getChecklists(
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
  Future<HttpResponse<GenericResponse<Checklist>>> getChecklistDetails(@Path(pkId) String id);

  @POST(epChecklistAnalytics)
  Future<HttpResponse<GenericResponse<ChecklistAnalytics>>> getChecklistAnalytics(
    @Body() AnalyticsParams params,
  );

  @PATCH(epChecklistMove)
  Future<HttpResponse<BaseResponse>> moveCheckLists(@Body() MoveDeleteParams params);

  @DELETE(epChecklistDelete)
  Future<HttpResponse<BaseResponse>> deleteCheckLists(@Body() MoveDeleteParams params);

  @DELETE(epChecklistDetails)
  Future<HttpResponse<BaseResponse>> deleteChecklist(@Path(pkId) String id);

  @POST(epChecklistSearch)
  Future<HttpResponse<GenericResponse<PaginationData<Checklist>>>> searchCheckList(
    @Query(qkPage) int page,
    @Query(qkLimit) int limit,
    @Body() PaginationParams params,
  );

  @DELETE(epGuestAttachment)
  Future<HttpResponse<BaseResponse>> deleteAttachment(@Field(pkAttachment) String param);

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
  Future<HttpResponse<GenericResponse<Budget>>> getBudgetDetails(@Path(pkId) String id);

  @POST(epBudgets)
  Future<HttpResponse<GenericResponse<PaginationData<BudgetGroup>>>> getBudgets(
    @Body() PaginationParams params,
  );

  @PATCH(epBudgetMove)
  Future<HttpResponse<BaseResponse>> moveBudgets(@Body() MoveDeleteParams params);

  @DELETE(epBudgetDelete)
  Future<HttpResponse<BaseResponse>> deleteBudgets(@Body() MoveDeleteParams params);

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

  @GET(epCounts)
  Future<HttpResponse<GenericResponse<CountsData>>> getCounts(@Path(pkSegment) String param);

  @POST(epExport)
  Future<HttpResponse<GenericResponse<Export>>> export(
    @Path(pkSegment) String param,
    @Body() ExportParams params,
  );

  @POST("{${fullPath}}")
  @MultiPart()
  Future<HttpResponse<dynamic>> fileUpload(@Path(fullPath) String path, @Body() FormData params);
}

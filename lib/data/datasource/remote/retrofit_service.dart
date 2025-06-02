import 'package:dio/dio.dart' hide Headers;
import 'package:perfect_wedding_planner/index.dart';
import 'package:retrofit/retrofit.dart';

part 'retrofit_service.g.dart';

@RestApi()
abstract class RetrofitService {
  factory RetrofitService(Dio dio, {required String baseUrl}) =
      _RetrofitService;

  @POST(epLogin)
  Future<HttpResponse<BaseResponse>> login(@Body() LoginParams params);

  @POST(epProfile)
  Future<HttpResponse<GenericResponse<UserProfile>>> getProfile();

  @POST(epSignUp)
  Future<HttpResponse<BaseResponse>> signup(@Body() RegisterParams params);

  @POST(epResendCode)
  Future<HttpResponse<BaseResponse>> resendCode(
    @Body() VerificationParams params,
  );

  @POST(epVerifyCode)
  Future<HttpResponse<BaseResponse>> verifyCode(
    @Body() VerificationParams params,
  );

  @POST(epValidateCode)
  Future<HttpResponse<GenericResponse<VerificationData>>> validateCode(
    @Body() VerificationParams params,
  );

  @POST(epForgotPassword)
  Future<HttpResponse<BaseResponse>> forgotPassword(
    @Body() VerificationParams params,
  );

  @POST(epResetPassword)
  Future<HttpResponse<BaseResponse>> resetPassword(
    @Body() VerificationParams params,
  );

  @POST(epWeddingCreate)
  Future<HttpResponse<BaseResponse>> createWedding(
    @Body() WeddingParams params,
  );

  @POST(epTables)
  Future<HttpResponse<GenericResponse<PaginationData<DropDown>>>> getTables(
    @Path(pkWId) String wId,
    @Body() PaginationParams params,
  );

  @POST(epTableCreate)
  Future<HttpResponse<GenericResponse<DropDown>>> createTable(
    @Path(pkWId) String wId,
    @Body() DropDownParams params,
  );

  @PUT(epTableUpdate)
  Future<HttpResponse<GenericResponse<DropDown>>> updateTable(
    @Path(pkWId) String wId,
    @Path(pkId) String id,
    @Body() DropDownParams params,
  );

  @POST(epMenu)
  Future<HttpResponse<GenericResponse<PaginationData<DropDown>>>> getMenus(
    @Path(pkWId) String wId,
    @Body() PaginationParams params,
  );

  @POST(epMenuCreate)
  Future<HttpResponse<GenericResponse<DropDown>>> createMenu(
    @Path(pkWId) String wId,
    @Body() DropDownParams params,
  );

  @PUT(epMenuUpdate)
  Future<HttpResponse<GenericResponse<DropDown>>> updateMenu(
    @Path(pkWId) String wId,
    @Path(pkId) String id,
    @Body() DropDownParams params,
  );

  @POST(epEvent)
  Future<HttpResponse<GenericResponse<PaginationData<DropDown>>>> getEvent(
    @Path(pkWId) String wId,
    @Body() PaginationParams params,
  );

  @POST(epEventCreate)
  Future<HttpResponse<GenericResponse<DropDown>>> createEvent(
    @Path(pkWId) String wId,
    @Body() DropDownParams params,
  );

  @PUT(epEventUpdate)
  Future<HttpResponse<GenericResponse<DropDown>>> updateEvent(
    @Path(pkWId) String wId,
    @Path(pkId) String id,
    @Body() DropDownParams params,
  );

  @POST(epRelationship)
  Future<HttpResponse<GenericResponse<PaginationData<DropDown>>>>
  getRelationship(@Path(pkWId) String wId, @Body() PaginationParams params);

  @POST(epRelationshipCreate)
  Future<HttpResponse<GenericResponse<DropDown>>> createRelationship(
    @Path(pkWId) String wId,
    @Body() DropDownParams params,
  );

  @PUT(epRelationshipUpdate)
  Future<HttpResponse<GenericResponse<DropDown>>> updateRelationship(
    @Path(pkWId) String wId,
    @Path(pkId) String id,
    @Body() DropDownParams params,
  );

  @POST(epAccommodation)
  Future<HttpResponse<GenericResponse<PaginationData<DropDown>>>>
  getAccommodation(@Path(pkWId) String wId, @Body() PaginationParams params);

  @POST(epAccommodationCreate)
  Future<HttpResponse<GenericResponse<DropDown>>> createAccommodation(
    @Path(pkWId) String wId,
    @Body() DropDownParams params,
  );

  @PUT(epAccommodationUpdate)
  Future<HttpResponse<GenericResponse<DropDown>>> updateAccommodation(
    @Path(pkWId) String wId,
    @Path(pkId) String id,
    @Body() DropDownParams params,
  );

  @POST(epTag)
  Future<HttpResponse<GenericResponse<PaginationData<DropDown>>>> getTag(
    @Path(pkWId) String wId,
    @Body() PaginationParams params,
  );

  @POST(epTagCreate)
  Future<HttpResponse<GenericResponse<DropDown>>> createTag(
    @Path(pkWId) String wId,
    @Body() DropDownParams params,
  );

  @PUT(epTagUpdate)
  Future<HttpResponse<GenericResponse<DropDown>>> updateTag(
    @Path(pkWId) String wId,
    @Path(pkId) String id,
    @Body() DropDownParams params,
  );

  @POST(epGuestCreate)
  Future<HttpResponse<GenericResponse<FileUploadData>>> createGuest(
    @Path(pkWId) String wId,
    @Body() GuestParams params,
  );

  @POST("{${fullPath}}")
  @MultiPart()
  Future<HttpResponse<dynamic>> fileUpload(
    @Path(fullPath) String path,
    @Body() FormData params,
  );
}

import 'package:dio/dio.dart' hide Headers;
import 'package:perfect_wedding_planner/index.dart';
import 'package:retrofit/retrofit.dart';

part 'guest_service.g.dart';

@RestApi()
abstract class GuestService {
  factory GuestService(Dio dio, {required String baseUrl}) = _GuestService;

  @POST(epGuests)
  Future<HttpResponse<GenericResponse<PaginationData<GuestGroup>>>> getGuests(
    @Body() PaginationParams params,
  );

  @POST(epGuestCreate)
  Future<HttpResponse<GenericResponse<FileUploadData>>> createGuest(
    @Body() GuestParams params,
  );

  @PUT(epGuestDetails)
  Future<HttpResponse<GenericResponse<FileUploadData>>> updateGuest(
    @Path(pkId) String id,
    @Body() GuestParams params,
  );

  @DELETE(epGuestDetails)
  Future<HttpResponse<BaseResponse>> deleteGuest(@Path(pkId) String id);

  @GET(epGuestDetails)
  Future<HttpResponse<GenericResponse<Guest>>> getGuestDetails(
    @Path(pkId) String id,
  );

  @GET(epGuestAnalytics)
  Future<HttpResponse<GenericResponse<GuestAnalytics>>> getGuestAnalytics();

  @PATCH(epGuestMove)
  Future<HttpResponse<BaseResponse>> moveGuests(
    @Body() MoveDeleteParams params,
  );

  @DELETE(epGuestDelete)
  Future<HttpResponse<BaseResponse>> deleteGuests(
    @Body() MoveDeleteParams params,
  );

  @DELETE(epGuestsReset)
  Future<HttpResponse<BaseResponse>> resetGuests();

  @POST(epGuestSearch)
  Future<HttpResponse<GenericResponse<PaginationData<Guest>>>> searchGuest(
    @Query(qkPage) int page,
    @Query(qkLimit) int limit,
    @Body() PaginationParams params,
  );

  @POST(epGuestsGifts)
  Future<HttpResponse<GenericResponse<PaginationData<Gift>>>> getGifts(
    @Body() PaginationParams params,
  );
}

import 'package:dio/dio.dart' hide Headers;
import 'package:perfect_wedding_planner/index.dart';
import 'package:retrofit/retrofit.dart';

part 'supplier_service.g.dart';

@RestApi()
abstract class SupplierService {
  factory SupplierService(Dio dio, {required String baseUrl}) =
      _SupplierService;

  @POST(epCreateSupplier)
  Future<HttpResponse<GenericResponse<FileUploadData>>> createSupplier(
    @Body() SupplierParams params,
  );

  @PUT(epSupplierDetails)
  Future<HttpResponse<GenericResponse<FileUploadData>>> updateSupplier(
    @Path(pkId) String id,
    @Body() SupplierParams params,
  );

  @DELETE(epSupplierDetails)
  Future<HttpResponse<BaseResponse>> deleteSupplier(@Path(pkId) String id);

  @GET(epSupplierDetails)
  Future<HttpResponse<GenericResponse<Supplier>>> getSupplierDetails(
    @Path(pkId) String id,
  );

  @POST(epSuppliers)
  Future<HttpResponse<GenericResponse<PaginationData<Supplier>>>> getSuppliers(
    @Body() PaginationParams params,
  );

  @POST(epSuppliers)
  Future<HttpResponse<GenericResponse<PaginationData<SupplierGroup>>>>
  getSupplierGroups(@Body() PaginationParams params);

  @POST(epSupplierMove)
  Future<HttpResponse<BaseResponse>> moveSuppliers(
    @Body() MoveDeleteParams params,
  );

  @DELETE(epSupplierDelete)
  Future<HttpResponse<BaseResponse>> deleteSuppliers(
    @Body() MoveDeleteParams params,
  );

  @POST(epSupplierAnalytics)
  Future<HttpResponse<GenericResponse<SupplierAnalytics>>>
  getSupplierAnalytics();

  @POST(epSupplierSearch)
  Future<HttpResponse<GenericResponse<PaginationData<Supplier>>>>
  searchSupplier(
    @Query(qkPage) int page,
    @Query(qkLimit) int limit,
    @Body() PaginationParams params,
  );
}

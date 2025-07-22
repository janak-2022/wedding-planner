import 'package:dio/dio.dart' hide Headers;
import 'package:perfect_wedding_planner/index.dart';
import 'package:retrofit/retrofit.dart';

part 'master_service.g.dart';

@RestApi()
abstract class MasterService {
  factory MasterService(Dio dio, {required String baseUrl}) = _MasterService;

  @POST(epTables)
  Future<HttpResponse<GenericResponse<PaginationData<DropDown>>>> getTables(
    @Body() PaginationParams params,
  );

  @POST(epTableCreate)
  Future<HttpResponse<GenericResponse<DropDown>>> createTable(
    @Body() DropDownParams params,
  );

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
  Future<HttpResponse<GenericResponse<DropDown>>> createMenu(
    @Body() DropDownParams params,
  );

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
  Future<HttpResponse<GenericResponse<DropDown>>> createEvent(
    @Body() DropDownParams params,
  );

  @PUT(epEventUpdate)
  Future<HttpResponse<GenericResponse<DropDown>>> updateEvent(
    @Path(pkId) String id,
    @Body() DropDownParams params,
  );

  @POST(epRelationships)
  Future<HttpResponse<GenericResponse<PaginationData<DropDown>>>>
  getRelationship(
    @Body() PaginationParams params,
  );

  @POST(epRelationshipCreate)
  Future<HttpResponse<GenericResponse<DropDown>>> createRelationship(
    @Body() DropDownParams params,
  );

  @PUT(epRelationshipUpdate)
  Future<HttpResponse<GenericResponse<DropDown>>> updateRelationship(
    @Path(pkId) String id,
    @Body() DropDownParams params,
  );

  @POST(epAccommodations)
  Future<HttpResponse<GenericResponse<PaginationData<DropDown>>>>
  getAccommodation(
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
  Future<HttpResponse<GenericResponse<DropDown>>> createTag(
    @Body() DropDownParams params,
  );

  @PUT(epTagUpdate)
  Future<HttpResponse<GenericResponse<DropDown>>> updateTag(
    @Path(pkId) String id,
    @Body() DropDownParams params,
  );

  @POST(epCategories)
  Future<HttpResponse<GenericResponse<PaginationData<Category>>>> getCategory(
    @Body() PaginationParams params,
  );

  @POST(epCategoriesCreate)
  Future<HttpResponse<GenericResponse<Category>>> createCategory(
    @Body() Category params,
  );

  @PUT(epCategoriesUpdate)
  Future<HttpResponse<GenericResponse<Category>>> updateCategory(
    @Path(pkId) String id,
    @Body() Category params,
  );

  @DELETE(epCategoriesUpdate)
  Future<HttpResponse<GenericResponse<Category>>> deleteCategory(
    @Path(pkId) String id,
  );

  @GET(epCounts)
  Future<HttpResponse<GenericResponse<CountsData>>> getCounts(
    @Path(pkSegment) String param,
  );

  @POST(epExport)
  Future<HttpResponse<GenericResponse<Export>>> export(
    @Path(pkSegment) String param,
    @Body() ExportParams params,
  );

  @POST("{${fullPath}}")
  @MultiPart()
  Future<HttpResponse<dynamic>> fileUpload(
    @Path(fullPath) String path,
    @Body() FormData params,
  );

  @DELETE(epGuestAttachment)
  Future<HttpResponse<BaseResponse>> deleteAttachment(
    @Field(pkAttachment) String param,
  );

  @GET(epStaticPage)
  Future<HttpResponse<GenericResponse<StaticPageData>>> getStaticPage(
    @Path(pkSegment) String segment,
    @Query(qkLanguage) String language,
  );

  @POST(epGallery)
  Future<HttpResponse<GenericResponse<PaginationData<GalleryImage>>>>
  getGallery(
    @Query(qkPage) int page,
    @Query(qkLimit) int limit,
    @Body() PaginationParams params,
  );

  @POST(epContactUs)
  Future<HttpResponse<GenericResponse<FileUploadData>>> contactUs(
      @Body() ContactUsParams params,
  );
}

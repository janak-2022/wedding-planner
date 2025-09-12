import 'package:dio/dio.dart' hide Headers;
import 'package:perfect_wedding_planner/index.dart';
import 'package:retrofit/retrofit.dart';

part 'note_service.g.dart';

@RestApi()
abstract class NoteService {
  factory NoteService(Dio dio, {required String baseUrl}) = _NoteService;

  @POST(epNotes)
  Future<HttpResponse<GenericResponse<PaginationData<Note>>>> getNotes(
    @Body() PaginationParams params,
  );

  @POST(epNoteCreate)
  Future<HttpResponse<GenericResponse<Note>>> createNote(
    @Field('title') String title,
    @Field('note') String description,
  );

  @PUT(epNoteDetails)
  Future<HttpResponse<GenericResponse<Note>>> updateNote(
    @Path(pkId) String id,
    @Field('title') String title,
    @Field('note') String description,
  );

  @DELETE(epNoteDetails)
  Future<HttpResponse<BaseResponse>> deleteNote(@Path(pkId) String id);

  @GET(epNoteDetails)
  Future<HttpResponse<GenericResponse<Note>>> getNoteDetails(
    @Path(pkId) String id,
  );
}

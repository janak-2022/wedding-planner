import 'package:perfect_wedding_planner/index.dart';

abstract interface class NoteRepository {
  const NoteRepository();

  ResultFuture<GenericResponse<List<Note>>> getNotes(PaginationParams params);

  ResultFuture<GenericResponse<Note>> createNote(Note params);

  ResultFuture<GenericResponse<Note>> updateNote(Note params);

  ResultFuture<BaseResponse> deleteNote(String params);
}

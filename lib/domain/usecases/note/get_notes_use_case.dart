import 'package:perfect_wedding_planner/index.dart';

class GetNotesUC
    extends UseCaseWithParams<GenericResponse<List<Note>>, PaginationParams> {
  const GetNotesUC(this._repository);

  final NoteRepository _repository;

  @override
  ResultFuture<GenericResponse<List<Note>>> call(PaginationParams params) =>
      _repository.getNotes(params);
}

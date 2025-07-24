import 'package:perfect_wedding_planner/index.dart';

class UpdateNoteUC extends UseCaseWithParams<GenericResponse<Note>, Note> {
  const UpdateNoteUC(this._repository);

  final NoteRepository _repository;

  @override
  ResultFuture<GenericResponse<Note>> call(Note params) =>
      _repository.updateNote(params);
}

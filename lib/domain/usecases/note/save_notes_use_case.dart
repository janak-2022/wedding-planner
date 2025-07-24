import 'package:perfect_wedding_planner/index.dart';

class SaveNoteUC extends UseCaseWithParams<GenericResponse<Note>, Note> {
  const SaveNoteUC(this._repository);

  final NoteRepository _repository;

  @override
  ResultFuture<GenericResponse<Note>> call(Note params) =>
      _repository.saveNote(params);
}

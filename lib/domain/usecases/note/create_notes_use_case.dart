import 'package:perfect_wedding_planner/index.dart';

class CreateNoteUC extends UseCaseWithParams<GenericResponse<Note>, Note> {
  const CreateNoteUC(this._repository);

  final NoteRepository _repository;

  @override
  ResultFuture<GenericResponse<Note>> call(Note params) =>
      _repository.createNote(params);
}

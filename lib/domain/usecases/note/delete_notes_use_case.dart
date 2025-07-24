import 'package:perfect_wedding_planner/index.dart';

class DeleteNoteUC extends UseCaseWithParams<BaseResponse, String> {
  const DeleteNoteUC(this._repository);

  final NoteRepository _repository;

  @override
  ResultFuture<BaseResponse> call(String params) =>
      _repository.deleteNote(params);
}

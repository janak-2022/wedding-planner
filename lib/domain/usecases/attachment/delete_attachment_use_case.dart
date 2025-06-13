import 'package:perfect_wedding_planner/index.dart';

class DeleteAttachmentUC extends UseCaseWithParams<BaseResponse, String> {
  const DeleteAttachmentUC(this._repository);

  final AttachmentRepository _repository;

  @override
  ResultFuture<BaseResponse> call(String params) =>
      _repository.deleteAttachment(params);
}

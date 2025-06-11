import 'package:perfect_wedding_planner/index.dart';

abstract interface class AttachmentRepository {
  const AttachmentRepository();

  ResultFuture<BaseResponse> deleteAttachment(String params);
}

import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class AttachmentRepositoryImpl implements AttachmentRepository {
  final AttachmentDataSource _dataSource;

  AttachmentRepositoryImpl(this._dataSource);

  @override
  ResultFuture<BaseResponse> deleteAttachment(String params) async {
    try {
      final result = await _dataSource.deleteAttachment(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}

import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class ChecklistRepositoryImpl implements ChecklistRepository {
  ChecklistRepositoryImpl(this._dataSource);

  final ChecklistDataSource _dataSource;

  @override
  ResultFuture<BaseResponse> createChecklist(ChecklistParams params) async {
    try {
      final result = await _dataSource.createChecklist(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<Checklist> getChecklist() async {
    try {
      final result = await _dataSource.getChecklist();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}

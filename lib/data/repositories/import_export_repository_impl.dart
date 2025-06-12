import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class ImportExportRepositoryImpl implements ImportExportRepository {
  final ImportExportDataSource _dataSource;

  ImportExportRepositoryImpl(this._dataSource);

  @override
  ResultFuture<GenericResponse<Export>> export(ExportParams params) async {
    try {
      final result = await _dataSource.export(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}

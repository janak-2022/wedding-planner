import 'package:perfect_wedding_planner/index.dart';

abstract interface class ImportExportDataSource {
  const ImportExportDataSource();

  Future<Export> export(ExportParams params);
}

class ImportExportDataSourceImpl implements ImportExportDataSource {
  ImportExportDataSourceImpl(this._networkInfo, this._retrofitService);

  final NetworkInfo _networkInfo;
  final RetrofitService _retrofitService;

  @override
  Future<Export> export(ExportParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.export(params.exportType?.name ?? '', params);
      });

      if (response.data != null) {
        return response.data!;
      }

      throw ApiException(
        statusCode: response.status,
        message: response.message,
      );
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}

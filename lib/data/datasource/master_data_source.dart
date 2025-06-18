import 'package:perfect_wedding_planner/index.dart';

abstract interface class MasterDataSource {
  const MasterDataSource();

  Future<CountsData> getCounts(SegmentType params);

  Future<Export> export(ExportParams params);
}

class MasterDataSourceImpl implements MasterDataSource {
  MasterDataSourceImpl(this._networkInfo, this._retrofitService);

  final NetworkInfo _networkInfo;
  final RetrofitService _retrofitService;

  @override
  Future<CountsData> getCounts(SegmentType params) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.getCounts(params.name);
      });

      return response.data ?? CountsData();
    } on ApiException {
      return CountsData();
    } on NetworkException {
      return CountsData();
    }
  }

  @override
  Future<Export> export(ExportParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.export(params.exportType?.name ?? '', params);
      });

      if (response.data != null) {
        return response.data!;
      }

      throw ApiException(statusCode: response.status, message: response.message);
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}

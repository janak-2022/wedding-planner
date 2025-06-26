import 'package:perfect_wedding_planner/index.dart';

abstract interface class MasterDataSource {
  const MasterDataSource();

  Future<CountsData> getCounts(SegmentType params);

  Future<Export> export(ExportParams params);
}

class MasterDataSourceImpl implements MasterDataSource {
  MasterDataSourceImpl(this._networkInfo, this._apis);

  final NetworkInfo _networkInfo;
  final MasterService _apis;

  @override
  Future<CountsData> getCounts(SegmentType params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getCounts(params.name);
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
        return _apis.export(params.exportType?.name ?? '', params);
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

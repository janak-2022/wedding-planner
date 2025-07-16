import 'package:perfect_wedding_planner/index.dart';

abstract interface class MasterDataSource {
  const MasterDataSource();

  Future<CountsData> getCounts(SegmentType params);

  Future<Export> export(ExportParams params);

  Future<StaticPageData> getStaticPage(StaticPage params);
}

class MasterDataSourceImpl implements MasterDataSource {
  MasterDataSourceImpl(this._networkInfo, this._preference, this._apis);

  final NetworkInfo _networkInfo;
  final PreferenceManager _preference;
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

  @override
  Future<StaticPageData> getStaticPage(StaticPage params) async {
    try {
      final language = await _preference.getLanguage();

      final response = await request(_networkInfo, () {
        return _apis.getStaticPage(params.toJson(), language);
      });

      return response.data ?? StaticPageData();
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}

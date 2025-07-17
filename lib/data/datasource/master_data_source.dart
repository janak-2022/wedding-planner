import 'package:perfect_wedding_planner/index.dart';

abstract interface class MasterDataSource {
  const MasterDataSource();

  Future<CountsData> getCounts(SegmentType params);

  Future<Export> export(ExportParams params);

  Future<StaticPageData> getStaticPage(StaticPage params);

  Future<List<GalleryImage>> getStaticGallery();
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

  @override
  Future<List<GalleryImage>> getStaticGallery() async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getGallery(1, 20, PaginationParams());
      });

      return response.data?.docs ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }

    /*  return [
      'https://images.unsplash.com/photo-1710609942195-b9dab8f48fc6?q=80&w=627&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      'https://images.unsplash.com/photo-1710609942195-b9dab8f48fc6?q=80&w=627&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      'https://images.unsplash.com/photo-1710609942195-b9dab8f48fc6?q=80&w=627&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      'https://images.unsplash.com/photo-1710609942195-b9dab8f48fc6?q=80&w=627&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      'https://images.unsplash.com/photo-1710609942195-b9dab8f48fc6?q=80&w=627&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      'https://images.unsplash.com/photo-1710609942195-b9dab8f48fc6?q=80&w=627&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      'https://images.unsplash.com/photo-1710609942195-b9dab8f48fc6?q=80&w=627&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      'https://images.unsplash.com/photo-1710609942195-b9dab8f48fc6?q=80&w=627&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    ];*/
  }
}

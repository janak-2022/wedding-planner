import 'package:perfect_wedding_planner/index.dart';

abstract interface class TagDataSource {
  const TagDataSource();

  Future<List<DropDown>> getTags();
}

class TagDataSourceImpl implements TagDataSource {
  TagDataSourceImpl(this._networkInfo, this._preference, this._retrofitService);

  final NetworkInfo _networkInfo;
  final PreferenceManager _preference;
  final RetrofitService _retrofitService;

  @override
  Future<List<DropDown>> getTags() async {
    try {
      final weddingId = (await _preference.getWedding())?.id;

      final response = await request(
        _networkInfo,
        () => _retrofitService.getTag(
          weddingId ?? '',
          PaginationParams(pagination: false),
        ),
      );

      return response.data?.docs ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}

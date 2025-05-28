import 'package:perfect_wedding_planner/index.dart';

abstract interface class RelationshipDataSource {
  const RelationshipDataSource();

  Future<List<DropDown>> getRelationships();
}

class RelationshipDataSourceImpl implements RelationshipDataSource {
  RelationshipDataSourceImpl(
    this._networkInfo,
    this._preference,
    this._retrofitService,
  );

  final NetworkInfo _networkInfo;
  final PreferenceManager _preference;
  final RetrofitService _retrofitService;

  @override
  Future<List<DropDown>> getRelationships() async {
    try {
      final weddingId = (await _preference.getWedding())?.id;

      final response = await request(
        _networkInfo,
        () => _retrofitService.getRelationship(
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

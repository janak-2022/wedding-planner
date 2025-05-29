import 'package:perfect_wedding_planner/index.dart';

abstract interface class RelationshipDataSource {
  const RelationshipDataSource();

  Future<List<DropDown>> getRelationships();

  Future<GenericResponse<DropDown>> createRelationship(DropDownParams params);

  Future<GenericResponse<DropDown>> updateRelationship(DropDownParams params);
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
      final wId = (await _preference.getWedding())?.id;

      final response = await request(
        _networkInfo,
        () => _retrofitService.getRelationship(
          wId ?? '',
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

  @override
  Future<GenericResponse<DropDown>> createRelationship(
    DropDownParams params,
  ) async {
    try {
      final wId = (await _preference.getWedding())?.id;

      final response = await request(_networkInfo, () {
        return _retrofitService.createRelationship(wId ?? '', params);
      });

      final data = DropDown(id: response.data?.id ?? '', name: params.name);

      return response.copyWith(data: data);
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<DropDown>> updateRelationship(
    DropDownParams params,
  ) async {
    try {
      final wId = (await _preference.getWedding())?.id;

      final response = await request(_networkInfo, () {
        return _retrofitService.updateRelationship(
          wId ?? '',
          params.id ?? '',
          params,
        );
      });

      final data = DropDown(id: params.id ?? '', name: params.name);

      return response.copyWith(data: data);
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}

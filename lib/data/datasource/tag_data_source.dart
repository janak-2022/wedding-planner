import 'package:perfect_wedding_planner/index.dart';

abstract interface class TagDataSource {
  const TagDataSource();

  Future<List<DropDown>> getTags();

  Future<GenericResponse<DropDown>> createTag(DropDownParams params);

  Future<GenericResponse<DropDown>> updateTag(DropDownParams params);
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

  @override
  Future<GenericResponse<DropDown>> createTag(DropDownParams params) async {
    try {
      final wId = (await _preference.getWedding())?.id;

      final response = await request(_networkInfo, () {
        return _retrofitService.createTag(wId ?? '', params);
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
  Future<GenericResponse<DropDown>> updateTag(DropDownParams params) async {
    try {
      final wId = (await _preference.getWedding())?.id;

      final response = await request(_networkInfo, () {
        return _retrofitService.updateTag(wId ?? '', params.id ?? '', params);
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

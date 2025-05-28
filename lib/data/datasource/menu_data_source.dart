import 'package:perfect_wedding_planner/index.dart';

abstract interface class MenuDataSource {
  const MenuDataSource();

  Future<List<DropDown>> getMenus();
}

class MenuDataSourceImpl implements MenuDataSource {
  MenuDataSourceImpl(
    this._networkInfo,
    this._preference,
    this._retrofitService,
  );

  final NetworkInfo _networkInfo;
  final PreferenceManager _preference;
  final RetrofitService _retrofitService;

  @override
  Future<List<DropDown>> getMenus() async {
    try {
      final weddingId = (await _preference.getWedding())?.id;

      final response = await request(
        _networkInfo,
        () => _retrofitService.getMenus(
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

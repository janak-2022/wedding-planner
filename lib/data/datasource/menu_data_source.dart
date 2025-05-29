import 'package:perfect_wedding_planner/index.dart';

abstract interface class MenuDataSource {
  const MenuDataSource();

  Future<List<DropDown>> getMenus();

  Future<GenericResponse<DropDown>> createMenu(DropDownParams params);

  Future<GenericResponse<DropDown>> updateMenu(DropDownParams params);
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
      final wId = (await _preference.getWedding())?.id;

      final response = await request(_networkInfo, () {
        return _retrofitService.getMenus(
          wId ?? '',
          PaginationParams(pagination: false),
        );
      });

      return response.data?.docs ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<DropDown>> createMenu(DropDownParams params) async {
    try {
      final wId = (await _preference.getWedding())?.id;

      final response = await request(_networkInfo, () {
        return _retrofitService.createMenu(wId ?? '', params);
      });

      final data = DropDown(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: params.name,
      );

      return response.copyWith(data: data);
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<DropDown>> updateMenu(DropDownParams params) async {
    try {
      final wId = (await _preference.getWedding())?.id;

      final response = await request(_networkInfo, () {
        return _retrofitService.updateMenu(wId ?? '', params.id ?? '', params);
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

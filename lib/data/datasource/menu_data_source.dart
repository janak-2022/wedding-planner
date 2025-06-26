import 'package:perfect_wedding_planner/index.dart';

abstract interface class MenuDataSource {
  const MenuDataSource();

  Future<List<DropDown>> getMenus();

  Future<GenericResponse<DropDown>> createMenu(DropDownParams params);

  Future<GenericResponse<DropDown>> updateMenu(DropDownParams params);
}

class MenuDataSourceImpl implements MenuDataSource {
  MenuDataSourceImpl(this._networkInfo, this._apis);

  final NetworkInfo _networkInfo;
  final MasterService _apis;

  @override
  Future<List<DropDown>> getMenus() async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getMenus(PaginationParams(pagination: false));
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
      final response = await request(_networkInfo, () {
        return _apis.createMenu(params);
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
  Future<GenericResponse<DropDown>> updateMenu(DropDownParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.updateMenu(params.id ?? '', params);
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

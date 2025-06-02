import 'package:perfect_wedding_planner/index.dart';

abstract interface class TableDataSource {
  const TableDataSource();

  Future<List<DropDown>> getTables();

  Future<GenericResponse<DropDown>> createTable(DropDownParams params);

  Future<GenericResponse<DropDown>> updateTable(DropDownParams params);
}

class TableDataSourceImpl implements TableDataSource {
  TableDataSourceImpl(this._networkInfo, this._retrofitService);

  final NetworkInfo _networkInfo;
  final RetrofitService _retrofitService;

  @override
  Future<List<DropDown>> getTables() async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.getTables(PaginationParams(pagination: false));
      });

      return response.data?.docs ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<DropDown>> createTable(DropDownParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.createTable(params);
      });

      final data = DropDown(
        id: response.data?.id ?? '',
        name: params.name,
        capacity: params.capacity ?? 0,
      );

      return response.copyWith(data: data);
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<DropDown>> updateTable(DropDownParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.updateTable(params.id ?? '', params);
      });

      final data = DropDown(
        id: params.id ?? '',
        name: params.name,
        capacity: params.capacity ?? 0,
      );

      return response.copyWith(data: data);
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}

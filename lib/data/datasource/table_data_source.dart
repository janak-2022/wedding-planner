import 'package:perfect_wedding_planner/index.dart';

abstract interface class TableDataSource {
  const TableDataSource();

  Future<List<DropDown>> getTables();

  Future<GenericResponse<DropDown>> createTable(DropDownParams params);

  Future<GenericResponse<DropDown>> updateTable(DropDownParams params);
}

class TableDataSourceImpl implements TableDataSource {
  TableDataSourceImpl(
    this._networkInfo,
    this._preference,
    this._retrofitService,
  );

  final NetworkInfo _networkInfo;
  final PreferenceManager _preference;
  final RetrofitService _retrofitService;

  @override
  Future<List<DropDown>> getTables() async {
    try {
      final weddingId = (await _preference.getWedding())?.id;

      final response = await request(_networkInfo, () {
        return _retrofitService.getTables(
          weddingId ?? '',
          PaginationParams(pagination: false, sort: 1),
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
  Future<GenericResponse<DropDown>> createTable(DropDownParams params) async {
    try {
      final weddingId = (await _preference.getWedding())?.id;

      final response = await request(_networkInfo, () {
        return _retrofitService.createTable(weddingId ?? '', params);
      });

      final data = DropDown(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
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
      final wId = (await _preference.getWedding())?.id;

      final response = await request(_networkInfo, () {
        return _retrofitService.updateTable(wId ?? '', params.id ?? '', params);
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

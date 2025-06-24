import 'package:perfect_wedding_planner/index.dart';

abstract interface class EventDataSource {
  const EventDataSource();

  Future<List<DropDown>> getEvents();

  Future<GenericResponse<DropDown>> createEvent(DropDownParams params);

  Future<GenericResponse<DropDown>> updateEvent(DropDownParams params);
}

class EventDataSourceImpl implements EventDataSource {
  EventDataSourceImpl(this._networkInfo, this._apis);

  final NetworkInfo _networkInfo;
  final MasterService _apis;

  @override
  Future<List<DropDown>> getEvents() async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getEvent(PaginationParams(pagination: false));
      });

      return response.data?.docs ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<DropDown>> createEvent(DropDownParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.createEvent(params);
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
  Future<GenericResponse<DropDown>> updateEvent(DropDownParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.updateEvent(params.id ?? '', params);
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

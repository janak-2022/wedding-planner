import 'package:perfect_wedding_planner/index.dart';

abstract interface class EventDataSource {
  const EventDataSource();

  Future<List<DropDown>> getEvents();
}

class EventDataSourceImpl implements EventDataSource {
  EventDataSourceImpl(
    this._networkInfo,
    this._preference,
    this._retrofitService,
  );

  final NetworkInfo _networkInfo;
  final PreferenceManager _preference;
  final RetrofitService _retrofitService;

  @override
  Future<List<DropDown>> getEvents() async {
    try {
      final weddingId = (await _preference.getWedding())?.id;

      final response = await request(
        _networkInfo,
        () => _retrofitService.getEvent(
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

import 'package:perfect_wedding_planner/index.dart';

abstract interface class AccommodationDataSource {
  const AccommodationDataSource();

  Future<List<DropDown>> getAccommodations();

  Future<GenericResponse<DropDown>> createAccommodation(DropDownParams params);

  Future<GenericResponse<DropDown>> updateAccommodation(DropDownParams params);
}

class AccommodationDataSourceImpl implements AccommodationDataSource {
  AccommodationDataSourceImpl(
    this._networkInfo,
    this._preference,
    this._retrofitService,
  );

  final NetworkInfo _networkInfo;
  final PreferenceManager _preference;
  final RetrofitService _retrofitService;

  @override
  Future<List<DropDown>> getAccommodations() async {
    try {
      final wId = (await _preference.getWedding())?.id;

      final response = await request(
        _networkInfo,
        () => _retrofitService.getAccommodation(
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
  Future<GenericResponse<DropDown>> createAccommodation(
    DropDownParams params,
  ) async {
    try {
      final wId = (await _preference.getWedding())?.id;

      final response = await request(_networkInfo, () {
        return _retrofitService.createAccommodation(wId ?? '', params);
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
  Future<GenericResponse<DropDown>> updateAccommodation(
    DropDownParams params,
  ) async {
    try {
      final wId = (await _preference.getWedding())?.id;

      final response = await request(_networkInfo, () {
        return _retrofitService.updateAccommodation(
          wId ?? '',
          params.id ?? '',
          params,
        );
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

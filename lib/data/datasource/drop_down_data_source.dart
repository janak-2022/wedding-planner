import 'package:perfect_wedding_planner/index.dart';

abstract interface class DropDownDataSource {
  const DropDownDataSource();

  Future<List<DropDown>> getTables();

  Future<List<DropDown>> getMenus();
  Future<List<DropDown>> getEvents();
  Future<List<DropDown>> getRelationships();
  Future<List<DropDown>> getAccommodations();
  Future<List<DropDown>> getTags();
}

class DropDownDataSourceImpl implements DropDownDataSource {
  DropDownDataSourceImpl(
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

      final response = await request(
        _networkInfo,
        () => _retrofitService.getTables(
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
  Future<List<DropDown>> getAccommodations() async {
    try {
      final weddingId = (await _preference.getWedding())?.id;

      final response = await request(
        _networkInfo,
        () => _retrofitService.getAccommodation(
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

  @override
  Future<List<DropDown>> getRelationships() async {
    try {
      final weddingId = (await _preference.getWedding())?.id;

      final response = await request(
        _networkInfo,
        () => _retrofitService.getRelationship(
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
}

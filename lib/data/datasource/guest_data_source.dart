import 'package:collection/collection.dart';
import 'package:perfect_wedding_planner/index.dart';

abstract interface class GuestDataSource {
  const GuestDataSource();

  Future<GenericResponse<List<GuestGroup>>> getGuests(PaginationParams params);

  Future<GenericResponse<Guest>> createGuest(GuestParams params);

  Future<GenericResponse<Guest>> updateGuest(GuestParams params);

  Future<BaseResponse> deleteGuest(String params);

  Future<GenericResponse<Guest>> getGuestDetails(String params);

  Future<GuestAnalytics> getAnalytics();

  Future<BaseResponse> moveGuests(MoveDeleteParams params);

  Future<BaseResponse> deleteGuests(MoveDeleteParams params);

  Future<PaginationData<Guest>> guestSearch(PaginationParams params);

  Future<List<String>> getRecentSearch();
}

class GuestDataSourceImpl implements GuestDataSource {
  GuestDataSourceImpl(
    this._networkInfo,
    this._preference,
    this._retrofitService,
  );

  final NetworkInfo _networkInfo;
  final PreferenceManager _preference;
  final RetrofitService _retrofitService;

  @override
  Future<GenericResponse<Guest>> createGuest(GuestParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.createGuest(params);
      });

      final items = response.data?.details ?? [];

      if (items.isNotEmpty) {
        await Future.wait(
          items.mapIndexed((index, item) {
            return requestUpload(
              _networkInfo,
              _retrofitService,
              endpoint: item.data.url,
              filePath: params.attachments?[index] ?? '',
              fields: item.data.fields,
            );
          }).toList(),
          eagerError: true,
        );
      }

      final details = await getGuestDetails(response.data?.id ?? '');

      return GenericResponse.success(
        message: response.message,
        data: details.data,
      );
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<List<GuestGroup>>> getGuests(
    PaginationParams params,
  ) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.getGuests(params);
      });

      return GenericResponse.success(
        message: response.message,
        data: response.data?.docs,
      );
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<Guest>> updateGuest(GuestParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.updateGuest(params.id ?? '', params);
      });

      final items = response.data?.details ?? [];

      if (items.isNotEmpty) {
        await Future.wait(
          items.mapIndexed((index, item) {
            return requestUpload(
              _networkInfo,
              _retrofitService,
              endpoint: item.data.url,
              filePath: params.attachments?[index] ?? '',
              fields: item.data.fields,
            );
          }).toList(),
          eagerError: true,
        );
      }

      final details = await getGuestDetails(params.id ?? '');

      return GenericResponse.success(
        message: response.message,
        data: details.data,
      );
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<BaseResponse> deleteGuest(String params) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.deleteGuest(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<Guest>> getGuestDetails(String params) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.getGuestDetails(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GuestAnalytics> getAnalytics() async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.getGuestAnalytics();
      });

      if (response.data != null) {
        return response.data!;
      }

      throw ApiException(
        statusCode: response.status,
        message: response.message,
      );
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<BaseResponse> moveGuests(MoveDeleteParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.moveGuests(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<BaseResponse> deleteGuests(MoveDeleteParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.deleteGuests(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<List<String>> getRecentSearch() async {
    try {
      return await _preference.getRecentSearch();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<PaginationData<Guest>> guestSearch(PaginationParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.guestSearch(params.page, params.limit, params);
      });

      if (response.data != null) {
        return response.data!;
      }

      throw ApiException(
        statusCode: response.status,
        message: response.message,
      );
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}

import 'dart:async';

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

  Future<BaseResponse> resetGuests();

  Future<PaginationData<Guest>> searchGuest(PaginationParams params);

  Future<List<Gift>> getGifts();
}

class GuestDataSourceImpl implements GuestDataSource {
  GuestDataSourceImpl(this._networkInfo, this._apis, this._service);

  final NetworkInfo _networkInfo;
  final GuestService _apis;
  final MasterService _service;

  @override
  Future<GenericResponse<Guest>> createGuest(GuestParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.createGuest(params);
      });

      await requestUploadMultiples(
        _networkInfo,
        _service,
        files: response.data?.images ?? [],
        attachments: params.attachments ?? [],
      );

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
        return _apis.getGuests(params);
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
        return _apis.updateGuest(params.id ?? '', params);
      });

      await requestUploadMultiples(
        _networkInfo,
        _service,
        files: response.data?.images ?? [],
        attachments: params.attachments ?? [],
      );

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
        return _apis.deleteGuest(params);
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
        return _apis.getGuestDetails(params);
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
        return _apis.getGuestAnalytics();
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
        return _apis.moveGuests(params);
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
        return _apis.deleteGuests(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<BaseResponse> resetGuests() async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.resetGuests();
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<PaginationData<Guest>> searchGuest(PaginationParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.searchGuest(params.page, params.limit, params);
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
  Future<List<Gift>> getGifts() async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getGifts(PaginationParams());
      });

      return response.data?.docs ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}

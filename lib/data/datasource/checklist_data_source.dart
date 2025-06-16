import 'dart:async';

import 'package:collection/collection.dart';
import 'package:perfect_wedding_planner/index.dart';

abstract interface class ChecklistDataSource {
  const ChecklistDataSource();

  Future<List<ChecklistGroup>> getChecklists(PaginationParams params);

  Future<GenericResponse<Checklist>> createChecklist(ChecklistParams params);

  Future<GenericResponse<Checklist>> updateChecklist(ChecklistParams params);

  Future<GenericResponse<Checklist>> getChecklistDetails(String params);

  Future<BaseResponse> deleteChecklist(String params);

  Future<ChecklistAnalytics> getAnalytics(AnalyticsParams params);

  Future<BaseResponse> moveCheckLists(MoveDeleteParams params);

  Future<BaseResponse> deleteCheckLists(MoveDeleteParams params);

  Future<PaginationData<Checklist>> searchCheckList(PaginationParams params);
}

class ChecklistDataSourceImpl implements ChecklistDataSource {
  ChecklistDataSourceImpl(this._networkInfo, this._retrofitService);

  final NetworkInfo _networkInfo;
  final RetrofitService _retrofitService;

  @override
  Future<List<ChecklistGroup>> getChecklists(PaginationParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.getChecklists(params);
      });

      return response.data?.docs ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<Checklist>> createChecklist(
    ChecklistParams params,
  ) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.createChecklist(params);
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

      final details = await getChecklistDetails(response.data?.id ?? '');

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
  Future<GenericResponse<Checklist>> updateChecklist(
    ChecklistParams params,
  ) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.updateChecklist(params.id ?? '', params);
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

      final details = await getChecklistDetails(params.id ?? '');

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
  Future<GenericResponse<Checklist>> getChecklistDetails(String params) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.getChecklistDetails(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<BaseResponse> deleteChecklist(String params) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.deleteChecklist(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<ChecklistAnalytics> getAnalytics(AnalyticsParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.getChecklistAnalytics(params);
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
  Future<BaseResponse> moveCheckLists(MoveDeleteParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.moveCheckLists(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<BaseResponse> deleteCheckLists(MoveDeleteParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.deleteCheckLists(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<PaginationData<Checklist>> searchCheckList(
    PaginationParams params,
  ) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.searchCheckList(
          params.page,
          params.limit,
          params,
        );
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

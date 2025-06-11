import 'dart:async';

import 'package:collection/collection.dart';
import 'package:perfect_wedding_planner/index.dart';

abstract interface class ChecklistDataSource {
  const ChecklistDataSource();

  Future<BaseResponse> createChecklist(ChecklistParams params);

  Future<Checklist> getChecklist();
}

class ChecklistDataSourceImpl implements ChecklistDataSource {
  ChecklistDataSourceImpl(this._networkInfo, this._retrofitService);

  final NetworkInfo _networkInfo;
  final RetrofitService _retrofitService;

  @override
  Future<BaseResponse> createChecklist(ChecklistParams params) async {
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

      return BaseResponse(status: response.status, message: response.message);
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<Checklist> getChecklist() async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.getChecklist();
      });

      return response.data ?? Checklist();
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}

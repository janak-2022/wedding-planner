import 'package:collection/collection.dart';
import 'package:perfect_wedding_planner/index.dart';

abstract interface class BudgetDataSource {
  const BudgetDataSource();

  Future<List<Budget>> getBudgets(PaginationParams params);

  Future<List<BudgetGroup>> getBudgetGroups(PaginationParams params);

  Future<GenericResponse<Budget>> createExpense(CreateExpenseParam params);

  Future<GenericResponse<Budget>> updateBudget(CreateExpenseParam params);

  Future<BaseResponse> deleteBudget(String params);

  Future<GenericResponse<Budget>> getBudgetDetails(String params);

  Future<BudgetAnalytics> getAnalytics(AnalyticsParams params);

  Future<BaseResponse> moveBudgets(MoveDeleteParams params);

  Future<BaseResponse> deleteBudgets(MoveDeleteParams params);

  Future<PaginationData<Budget>> searchBudget(PaginationParams params);
}

class BudgetDataSourceImpl implements BudgetDataSource {
  BudgetDataSourceImpl(this._networkInfo, this._apis, this._service);

  final NetworkInfo _networkInfo;
  final BudgetService _apis;
  final MasterService _service;

  @override
  Future<List<Budget>> getBudgets(PaginationParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getBudgets(params);
      });

      return response.data?.docs ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<List<BudgetGroup>> getBudgetGroups(PaginationParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getBudgetGroups(params);
      });

      return response.data?.docs ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<Budget>> createExpense(CreateExpenseParam params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.createExpanse(params);
      });

      final items = response.data?.details ?? [];

      if (items.isNotEmpty) {
        await Future.wait(
          items.mapIndexed((index, item) {
            return requestUpload(
              _networkInfo,
              _service,
              endpoint: item.data.url,
              filePath: params.attachments?[index] ?? '',
              fields: item.data.fields,
            );
          }).toList(),
          eagerError: true,
        );
      }

      final details = await getBudgetDetails(response.data?.id ?? '');

      return GenericResponse.success(message: response.message, data: details.data);
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<Budget>> updateBudget(CreateExpenseParam params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.updateBudget(params.id ?? '', params);
      });

      final items = response.data?.details ?? [];

      if (items.isNotEmpty) {
        await Future.wait(
          items.mapIndexed((index, item) {
            return requestUpload(
              _networkInfo,
              _service,
              endpoint: item.data.url,
              filePath: params.attachments?[index] ?? '',
              fields: item.data.fields,
            );
          }).toList(),
          eagerError: true,
        );
      }

      final details = await getBudgetDetails(params.id ?? '');

      return GenericResponse.success(message: response.message, data: details.data);
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<BaseResponse> deleteBudget(String params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.deleteBudget(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<Budget>> getBudgetDetails(String params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getBudgetDetails(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<BudgetAnalytics> getAnalytics(AnalyticsParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getBudgetAnalytics(params);
      });

      if (response.data != null) {
        return response.data!;
      }

      throw ApiException(statusCode: response.status, message: response.message);
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<BaseResponse> moveBudgets(MoveDeleteParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.moveBudgets(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<BaseResponse> deleteBudgets(MoveDeleteParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.deleteBudgets(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<PaginationData<Budget>> searchBudget(PaginationParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.searchBudget(params.page, params.limit, params);
      });

      if (response.data != null) {
        return response.data!;
      }

      throw ApiException(statusCode: response.status, message: response.message);
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}

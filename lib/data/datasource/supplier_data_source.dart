import 'package:collection/collection.dart';
import 'package:perfect_wedding_planner/index.dart';

abstract interface class SupplierDataSource {
  const SupplierDataSource();

  Future<List<Supplier>> getSuppliers(PaginationParams params);

  Future<List<SupplierGroup>> getSupplierGroups(PaginationParams params);

  Future<GenericResponse<Supplier>> createSupplier(SupplierParams params);

  Future<GenericResponse<Supplier>> updateSupplier(SupplierParams params);

  Future<BaseResponse> deleteSupplier(String params);

  Future<GenericResponse<Supplier>> getSupplierDetails(String params);

  Future<SupplierAnalytics> getAnalytics();

  Future<BaseResponse> moveSuppliers(MoveDeleteParams params);

  Future<BaseResponse> deleteSuppliers(MoveDeleteParams params);

  Future<PaginationData<Supplier>> searchSupplier(PaginationParams params);
}

class SupplierDataSourceImpl implements SupplierDataSource {
  SupplierDataSourceImpl(this._networkInfo, this._apis, this._service);

  final NetworkInfo _networkInfo;
  final SupplierService _apis;
  final MasterService _service;

  @override
  Future<List<Supplier>> getSuppliers(PaginationParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getSuppliers(params);
      });

      return response.data?.docs ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<List<SupplierGroup>> getSupplierGroups(PaginationParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getSupplierGroups(params);
      });

      return response.data?.docs ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<Supplier>> createSupplier(
    SupplierParams params,
  ) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.createSupplier(params);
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

      final details = await getSupplierDetails(response.data?.id ?? '');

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
  Future<GenericResponse<Supplier>> updateSupplier(
    SupplierParams params,
  ) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.updateSupplier(params.id ?? '', params);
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

      final details = await getSupplierDetails(params.id ?? '');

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
  Future<BaseResponse> deleteSupplier(String params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.deleteSupplier(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<Supplier>> getSupplierDetails(String params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getSupplierDetails(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<SupplierAnalytics> getAnalytics() async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getSupplierAnalytics();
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
  Future<BaseResponse> moveSuppliers(MoveDeleteParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.moveSuppliers(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<BaseResponse> deleteSuppliers(MoveDeleteParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.deleteSuppliers(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<PaginationData<Supplier>> searchSupplier(
    PaginationParams params,
  ) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.searchSupplier(params.page, params.limit, params);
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

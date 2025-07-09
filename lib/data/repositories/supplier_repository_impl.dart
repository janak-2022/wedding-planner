import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class SupplierRepositoryImpl implements SupplierRepository {
  SupplierRepositoryImpl(this._dataSource);

  final SupplierDataSource _dataSource;

  @override
  ResultFuture<List<Supplier>> getSuppliers(PaginationParams params) async {
    try {
      final result = await _dataSource.getSuppliers(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<List<SupplierGroup>> getSupplierGroups(
    PaginationParams params,
  ) async {
    try {
      final result = await _dataSource.getSupplierGroups(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<Supplier>> createSupplier(
    SupplierParams params,
  ) async {
    try {
      final result = await _dataSource.createSupplier(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<Supplier>> updateSupplier(
    SupplierParams params,
  ) async {
    try {
      final result = await _dataSource.updateSupplier(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> deleteSupplier(String params) async {
    try {
      final result = await _dataSource.deleteSupplier(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<Supplier>> getSupplierDetails(
    String params,
  ) async {
    try {
      final result = await _dataSource.getSupplierDetails(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<SupplierAnalytics> getAnalytics() async {
    try {
      final result = await _dataSource.getAnalytics();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> moveSuppliers(MoveDeleteParams params) async {
    try {
      final result = await _dataSource.moveSuppliers(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> deleteSuppliers(MoveDeleteParams params) async {
    try {
      final result = await _dataSource.deleteSuppliers(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<PaginationData<Supplier>> searchSupplier(
    PaginationParams params,
  ) async {
    try {
      final result = await _dataSource.searchSupplier(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}

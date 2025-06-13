import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestRepositoryImpl implements GuestRepository {
  final GuestDataSource _dataSource;

  GuestRepositoryImpl(this._dataSource);

  @override
  ResultFuture<GenericResponse<List<GuestGroup>>> getGuests(
    PaginationParams params,
  ) async {
    try {
      final result = await _dataSource.getGuests(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<Guest>> createGuest(GuestParams params) async {
    try {
      final result = await _dataSource.createGuest(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<Guest>> updateGuest(GuestParams params) async {
    try {
      final result = await _dataSource.updateGuest(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> deleteGuest(String params) async {
    try {
      final result = await _dataSource.deleteGuest(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<Guest>> getGuestDetails(String params) async {
    try {
      final result = await _dataSource.getGuestDetails(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GuestAnalytics> getAnalytics() async {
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
  ResultFuture<BaseResponse> moveGuests(MoveDeleteParams params) async {
    try {
      final result = await _dataSource.moveGuests(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> deleteGuests(MoveDeleteParams params) async {
    try {
      final result = await _dataSource.deleteGuests(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<PaginationData<Guest>> guestSearch(
    PaginationParams params,
  ) async {
    try {
      final result = await _dataSource.guestSearch(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  Future<List<String>> getRecentSearch() async {
    return await _dataSource.getRecentSearch();
  }
}

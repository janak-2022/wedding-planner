import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class AccommodationRepositoryImpl implements AccommodationRepository {
  final AccommodationDataSource _dataSource;

  AccommodationRepositoryImpl(this._dataSource);

  @override
  ResultFuture<List<DropDown>> getAccommodations() async {
    try {
      final result = await _dataSource.getAccommodations();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<DropDown>> createAccommodation(
    DropDownParams params,
  ) async {
    try {
      final result = await _dataSource.createAccommodation(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<DropDown>> updateAccommodation(
    DropDownParams params,
  ) async {
    try {
      final result = await _dataSource.updateAccommodation(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}

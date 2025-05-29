import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class MenuRepositoryImpl implements MenuRepository {
  final MenuDataSource _dataSource;

  MenuRepositoryImpl(this._dataSource);

  @override
  ResultFuture<List<DropDown>> getMenus() async {
    try {
      final result = await _dataSource.getMenus();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<DropDown>> createMenu(
    DropDownParams params,
  ) async {
    try {
      final result = await _dataSource.createMenu(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<DropDown>> updateMenu(
    DropDownParams params,
  ) async {
    try {
      final result = await _dataSource.updateMenu(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}

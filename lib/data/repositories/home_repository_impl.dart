import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeDataSource _dataSource;

  HomeRepositoryImpl(this._dataSource);

  @override
  ResultFuture<GenericResponse<HomeData>> getHome() async {
    try {
      final result = await _dataSource.getHome();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}

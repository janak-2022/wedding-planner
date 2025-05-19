import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._dataSource);

  final AuthDataSource _dataSource;

  @override
  ResultFuture<InitialData> authenticated() async {
    try {
      return Right(await _dataSource.authenticated());
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message, statusCode: e.statusCode));
    }
  }

  @override
  ResultFuture<GenericResponse<UserProfile>> login(LoginParams params) async {
    try {
      final result = await _dataSource.login(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(ApiFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message, statusCode: e.statusCode));
    }
  }
}

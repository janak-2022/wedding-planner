import 'package:perfect_wedding_planner/index.dart';

abstract interface class AuthRepository {
  const AuthRepository();

  ResultFuture<bool> authenticated();

  ResultFuture<GenericResponse<UserProfile>> login(LoginParams params);
}

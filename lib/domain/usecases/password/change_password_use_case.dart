import 'package:perfect_wedding_planner/index.dart';

class ChangePasswordUC extends UseCaseWithParams<BaseResponse, PasswordParams> {
  const ChangePasswordUC(this._repository);

  final PasswordRepository _repository;

  @override
  ResultFuture<BaseResponse> call(PasswordParams params) =>
      _repository.changePassword(params);
}

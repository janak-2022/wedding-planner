import 'package:perfect_wedding_planner/index.dart';

class ValidateCodeUC
    extends
        UseCaseWithParams<
          GenericResponse<VerificationData>,
          VerificationParams
        > {
  const ValidateCodeUC(this._repository);

  final AuthRepository _repository;

  @override
  ResultFuture<GenericResponse<VerificationData>> call(
    VerificationParams params,
  ) => _repository.validateCode(params);
}

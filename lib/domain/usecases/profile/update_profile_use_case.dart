import 'package:perfect_wedding_planner/index.dart';

class UpdateProfileUC extends UseCaseWithParams<BaseResponse, UserProfile> {
  const UpdateProfileUC(this._repository);

  final ProfileRepository _repository;

  @override
  ResultFuture<BaseResponse> call(UserProfile profile) =>
      _repository.updateProfile(profile);
}

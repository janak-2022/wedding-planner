import 'package:perfect_wedding_planner/index.dart';

class UpdateProfileUC extends UseCaseWithParams<UserProfile, ProfileParams> {
  const UpdateProfileUC(this._repository);

  final ProfileRepository _repository;

  @override
  ResultFuture<UserProfile> call(ProfileParams profile) =>
      _repository.updateProfile(profile);
}

import 'package:perfect_wedding_planner/index.dart';

class GetProfileUC extends UseCaseWithParams<UserProfile, String?> {
  const GetProfileUC(this._repository);

  final ProfileRepository _repository;

  @override
  ResultFuture<UserProfile> call(String? param) =>
      _repository.getProfile(param);
}

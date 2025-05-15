import 'package:perfect_wedding_planner/index.dart';

class GetProfileUC extends UseCaseWithoutParams<UserProfile> {
  const GetProfileUC(this._repository);

  final ProfileRepository _repository;

  @override
  ResultFuture<UserProfile> call() => _repository.getProfile();
}

import 'package:perfect_wedding_planner/index.dart';

class GetLocalProfileUC extends UseCaseWithoutParams<UserProfile> {
  const GetLocalProfileUC(this._repository);

  final ProfileRepository _repository;

  @override
  ResultFuture<UserProfile> call() => _repository.getLocalProfile();
}

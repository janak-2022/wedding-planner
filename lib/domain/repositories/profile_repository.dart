import 'package:perfect_wedding_planner/index.dart';

abstract interface class ProfileRepository {
  const ProfileRepository();

  ResultFuture<bool> logout();

  ResultFuture<UserProfile> getProfile();

  ResultFuture<UserProfile> getLocalProfile();

  ResultFuture<BaseResponse> updateProfile(UserProfile profile);

  ResultFuture<bool> deleteAccount();
}

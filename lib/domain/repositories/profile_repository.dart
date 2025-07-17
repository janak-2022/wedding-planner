import 'package:perfect_wedding_planner/index.dart';

abstract interface class ProfileRepository {
  const ProfileRepository();

  ResultFuture<bool> logout();

  ResultFuture<UserProfile> getProfile();

  ResultFuture<UserProfile> getLocalProfile();

  ResultFuture<UserProfile> updateProfile(ProfileParams params);

  ResultFuture<bool> deleteAccount();
}

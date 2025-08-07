import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

@freezed
abstract class UserProfile with _$UserProfile {
  const UserProfile._();

  const factory UserProfile({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String name,
    @Default('') String email,
    @Default('') String avatar,
    @Default('') String mobile,
    @Default('') String countryDialCode,
    @Default('') String currency,
    @Default('') String language,
    @Default(true) bool weddingCreated,
    Wedding? wedding,
    @Default([]) List<Wedding> weddings,
    @Default(NotificationSettings()) NotificationSettings notification,
    @Default('') String referralCode,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);

  Currency getCurrency() => Currency.fromKey(currency);

  Language getLanguage() => Language.fromKey(language);

  ProfileParams get params {
    return ProfileParams(
      name: name,
      currency: currency,
      language: language,
      wedding: wedding?.getParams(),
      notification: notification,
    );
  }
}

@freezed
abstract class Wedding with _$Wedding {
  const Wedding._();

  const factory Wedding({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String inviteCode,
    @Default('') String cover,
    @Default(WeddingUser()) WeddingUser user,
    @Default(0) int budget,
    WeddingDay? days,
    WeddingSeason? season,
    int? marriageYear,
    PartnerType? partner1,
    String? partner1Name,
    PartnerType? partner2,
    String? partner2Name,
    DateTime? weddingDate,
  }) = _Wedding;

  factory Wedding.fromJson(Map<String, dynamic> json) =>
      _$WeddingFromJson(json);

  WeddingParams getParams() {
    return WeddingParams(
      weddingId: id,
      weddingDate: weddingDate,
      marriageYear: marriageYear,
      partner1: partner1?.toJson(),
      partner1Name: partner1Name,
      partner2: partner2?.toJson(),
      partner2Name: partner2Name,
      days: days?.toJson(),
      season: season?.toJson(),
      budget: budget > 0 ? budget : null,
    );
  }
}

@freezed
abstract class WeddingUser with _$WeddingUser {
  const WeddingUser._();

  const factory WeddingUser({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String name,
    @Default('') String email,
    @Default('') String mobile,
    @Default('') String countryDialCode,
  }) = _WeddingUser;

  factory WeddingUser.fromJson(Map<String, dynamic> json) =>
      _$WeddingUserFromJson(json);
}

@freezed
abstract class NotificationSettings with _$NotificationSettings {
  const NotificationSettings._();

  const factory NotificationSettings({
    @Default(false) bool emailNotification,
    @Default(false) bool newsLetterNotification,
    @Default(false) bool eventNotification,
    @Default(false) bool dueDateNotification,
  }) = _NotificationSettings;

  factory NotificationSettings.fromJson(Map<String, dynamic> json) =>
      _$NotificationSettingsFromJson(json);

  bool get allNotifications {
    return emailNotification &&
        newsLetterNotification &&
        eventNotification &&
        dueDateNotification;
  }
}

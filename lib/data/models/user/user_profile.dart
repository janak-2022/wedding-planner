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
    @Default('') String phone,
    @Default('') String countryDialCode,
    @Default('') String currency,
    @Default('') String language,
    @Default(true) bool weddingCreated,
    @Default([]) List<Wedding> weddings,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);

  Wedding? get wedding {
    if (weddings.isNotEmpty) {
      return weddings.first;
    }
    return null;
  }

  Currency getCurrency() => Currency.fromKey(currency);
}

@freezed
abstract class Wedding with _$Wedding {
  const Wedding._();

  const factory Wedding({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String name,
  }) = _Wedding;

  factory Wedding.fromJson(Map<String, dynamic> json) =>
      _$WeddingFromJson(json);
}

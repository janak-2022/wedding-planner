import 'package:freezed_annotation/freezed_annotation.dart';

part 'wedding_users.freezed.dart';
part 'wedding_users.g.dart';

@freezed
abstract class WeddingUsers with _$WeddingUsers {
  const WeddingUsers._();

  const factory WeddingUsers({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String countryDialCode,
    @Default('') String email,
    @Default('') String mobile,
    @Default('') String name,
  }) = _WeddingUsers;

  factory WeddingUsers.fromJson(Map<String, dynamic> json) =>
      _$WeddingUsersFromJson(json);
}

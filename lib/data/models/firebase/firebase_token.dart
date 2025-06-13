import 'package:freezed_annotation/freezed_annotation.dart';

part 'firebase_token.freezed.dart';

part 'firebase_token.g.dart';

@freezed
abstract class FirebaseToken with _$FirebaseToken {
  const FirebaseToken._();

  const factory FirebaseToken({
    @Default('') String token,
    @Default(false) bool synced,
  }) = _FirebaseToken;

  factory FirebaseToken.fromJson(Map<String, Object?> json) =>
      _$FirebaseTokenFromJson(json);
}

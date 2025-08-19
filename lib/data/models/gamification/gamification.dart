import 'package:freezed_annotation/freezed_annotation.dart';

part 'gamification.freezed.dart';
part 'gamification.g.dart';

@freezed
abstract class Gamification with _$Gamification {
  Gamification._();

  factory Gamification({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String icon,
    @Default('') String title,
    @Default('') String description,
  }) = _Gamification;

  factory Gamification.fromJson(Map<String, Object?> json) =>
      _$GamificationFromJson(json);
}

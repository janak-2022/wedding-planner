import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'profile_params.freezed.dart';
part 'profile_params.g.dart';

@freezed
abstract class ProfileParams with _$ProfileParams {
  const ProfileParams._();

  const factory ProfileParams({
    @JsonKey(includeIfNull: false) String? name,
    @JsonKey(includeIfNull: false) String? currency,
    @JsonKey(includeIfNull: false) String? language,
    @JsonKey(includeIfNull: false) WeddingParams? wedding,
    @Default(NotificationSettings()) NotificationSettings notification,
  }) = _ProfileParams;

  factory ProfileParams.fromJson(Map<String, dynamic> json) =>
      _$ProfileParamsFromJson(json);
}

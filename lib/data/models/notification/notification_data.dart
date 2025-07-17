import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_data.freezed.dart';
part 'notification_data.g.dart';

@freezed
abstract class NotificationData with _$NotificationData {
  const NotificationData._();

  const factory NotificationData({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String title,
    @Default('') String subtitle,
    @Default(false) bool isRead,
    DateTime? date,
  }) = _NotificationData;

  factory NotificationData.fromJson(Map<String, dynamic> json) =>
      _$NotificationDataFromJson(json);
}

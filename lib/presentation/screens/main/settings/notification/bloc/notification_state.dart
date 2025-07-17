part of 'notification_cubit.dart';

@freezed
class NotificationState with _$NotificationState {
  const factory NotificationState.initial() = _Initial;

  const factory NotificationState.loading() = _Loading;

  const factory NotificationState.refresh() = _Refresh;

  const factory NotificationState.success(List<NotificationData> items) =
      _Success;

  const factory NotificationState.failed() = _Failed;
}

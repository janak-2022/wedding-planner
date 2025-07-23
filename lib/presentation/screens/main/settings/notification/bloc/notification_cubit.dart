import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/data/index.dart';

part 'notification_cubit.freezed.dart';
part 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  NotificationCubit() : super(const NotificationState.initial());

  final allNotifications = ValueNotifier<bool>(false);
  final emailNotifications = ValueNotifier<bool>(false);
  final newsletterNotifications = ValueNotifier<bool>(false);
  final upcomingEventNotifications = ValueNotifier<bool>(false);
  final dueDateNotifications = ValueNotifier<bool>(false);

  void init() => _getNotifications();

  Future<void> refresh() async => await _getNotifications(refresh: true);

  Future<void> _getNotifications({bool refresh = false}) async {
    if (refresh) {
      emit(const NotificationState.refresh());
    } else {
      emit(const NotificationState.loading());
    }

    await Future.delayed(Duration(seconds: 3), () {
      final items = [
        NotificationData(
          title: 'Due Date',
          subtitle: 'Lorem Ipsum is simply dummy text ',
          date: DateTime.now(),
        ),
        NotificationData(
          title: 'Tips: Lorem Ipsum ',
          subtitle: 'Lorem Ipsum is simply dummy text ',
          date: DateTime.now(),
        ),
        NotificationData(
          title: 'Daily Activity',
          subtitle: 'Lorem Ipsum is simply dummy text ',
          date: DateTime.now(),
          isRead: true,
        ),
        NotificationData(
          title: 'New Budget added',
          subtitle: 'Lorem Ipsum is simply dummy text ',
          date: DateTime.now(),
          isRead: true,
        ),
      ];

      emit(NotificationState.success(items));
    });
  }

  Future<void> onUpdateNotificationSettings(BuildContext context) async {}
}

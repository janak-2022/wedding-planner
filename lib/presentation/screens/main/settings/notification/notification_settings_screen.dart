import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class NotificationSettingsScreen extends StatelessWidget {
  const NotificationSettingsScreen({super.key});

  void _onUpdateNotificationSettings(BuildContext context, UserProfile data) {
    final cubit = context.read<ProfileCubit>();

    final notification = data.notification.copyWith(
      emailNotification: cubit.emailNotifications.value,
      newsLetterNotification: cubit.newsletterNotifications.value,
      eventNotification: cubit.upcomingEventNotifications.value,
      dueDateNotification: cubit.dueDateNotifications.value,
    );

    cubit.allNotifications.value = notification.allNotifications;

    cubit.onUpdateSettings(context, data.copyWith(notification: notification));
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.notification),
      body: ProfileBuilderWidget(
        builder: (context, data) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10),
                ValueListenableBuilder(
                  valueListenable: cubit.allNotifications,
                  builder: (context, snapshot, _) {
                    return _NotificationTypeSwitchWidget(
                      title: context.strings.turnAllNotificationsTitle,
                      subtitle: context.strings.turnAllNotificationsSubtitle,
                      snapshot: snapshot,
                      onChanged: (value) {
                        cubit.emailNotifications.value = value;
                        cubit.newsletterNotifications.value = value;
                        cubit.upcomingEventNotifications.value = value;
                        cubit.dueDateNotifications.value = value;
                        _onUpdateNotificationSettings(context, data);
                      },
                    );
                  },
                ),
                Divider(height: 10),
                ValueListenableBuilder(
                  valueListenable: cubit.emailNotifications,
                  builder: (context, snapshot, _) {
                    return _NotificationTypeSwitchWidget(
                      title: context.strings.emailNotificationsTitle,
                      subtitle: context.strings.emailNotificationsSubtitle,
                      snapshot: snapshot,
                      onChanged: (value) {
                        cubit.emailNotifications.value = value;
                        _onUpdateNotificationSettings(context, data);
                      },
                    );
                  },
                ),
                Divider(height: 10),
                ValueListenableBuilder(
                  valueListenable: cubit.newsletterNotifications,
                  builder: (context, snapshot, _) {
                    return _NotificationTypeSwitchWidget(
                      title: context.strings.emailNewsletterNotificationsTitle,
                      subtitle:
                          context.strings.emailNewsletterNotificationsSubtitle,
                      snapshot: snapshot,
                      onChanged: (value) {
                        cubit.newsletterNotifications.value = value;
                        _onUpdateNotificationSettings(context, data);
                      },
                    );
                  },
                ),
                Divider(height: 10),
                ValueListenableBuilder(
                  valueListenable: cubit.upcomingEventNotifications,
                  builder: (context, snapshot, _) {
                    return _NotificationTypeSwitchWidget(
                      title: context.strings.upcomingEventNotificationsTitle,
                      subtitle:
                          context.strings.upcomingEventNotificationsSubtitle,
                      snapshot: snapshot,
                      onChanged: (value) {
                        cubit.upcomingEventNotifications.value = value;
                        _onUpdateNotificationSettings(context, data);
                      },
                    );
                  },
                ),
                Divider(height: 10),
                ValueListenableBuilder(
                  valueListenable: cubit.dueDateNotifications,
                  builder: (context, snapshot, _) {
                    return _NotificationTypeSwitchWidget(
                      title: context.strings.dueDateNotificationsTitle,
                      subtitle: context.strings.dueDateNotificationsSubtitle,
                      snapshot: snapshot,
                      onChanged: (value) {
                        cubit.dueDateNotifications.value = value;
                        _onUpdateNotificationSettings(context, data);
                      },
                    );
                  },
                ),
                Divider(height: 10),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _NotificationTypeSwitchWidget extends StatelessWidget {
  const _NotificationTypeSwitchWidget({
    required this.title,
    required this.subtitle,
    required this.snapshot,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool snapshot;
  final void Function(bool value) onChanged;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 20),
      trailing: SwitchWidget(
        value: snapshot,
        onChanged: (value) => onChanged.call(!snapshot),
      ),
      title: Text(title),
      subtitle: Text(subtitle),
      titleTextStyle: context.textStyles.textStyle16.copyWith(
        fontWeight: FontWeight.w500,
      ),
      subtitleTextStyle: context.textStyles.textStyle14.copyWith(
        color: AppColors.cTextLight,
      ),
    );
  }
}

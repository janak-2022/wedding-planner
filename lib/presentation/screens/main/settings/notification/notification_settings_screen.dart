import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class NotificationSettingsScreen extends StatelessWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NotificationCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.notification),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            _NotificationTypeSwitchWidget(
              title: context.strings.turnAllNotificationsTitle,
              subtitle: context.strings.turnAllNotificationsSubtitle,
              notifier: cubit.allNotifications,
            ),
            Divider(height: 10),
            _NotificationTypeSwitchWidget(
              title: context.strings.emailNotificationsTitle,
              subtitle: context.strings.emailNotificationsSubtitle,
              notifier: cubit.emailNotifications,
            ),
            Divider(height: 10),
            _NotificationTypeSwitchWidget(
              title: context.strings.emailNewsletterNotificationsTitle,
              subtitle: context.strings.emailNewsletterNotificationsSubtitle,
              notifier: cubit.newsletterNotifications,
            ),
            Divider(height: 10),
            _NotificationTypeSwitchWidget(
              title: context.strings.upcomingEventNotificationsTitle,
              subtitle: context.strings.upcomingEventNotificationsSubtitle,
              notifier: cubit.upcomingEventNotifications,
            ),
            Divider(height: 10),
            _NotificationTypeSwitchWidget(
              title: context.strings.dueDateNotificationsTitle,
              subtitle: context.strings.dueDateNotificationsSubtitle,
              notifier: cubit.dueDateNotifications,
            ),
            Divider(height: 10),
          ],
        ),
      ),
    );
  }
}

class _NotificationTypeSwitchWidget extends StatelessWidget {
  const _NotificationTypeSwitchWidget({
    required this.title,
    required this.subtitle,
    required this.notifier,
  });

  final String title;
  final String subtitle;
  final ValueNotifier<bool> notifier;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: notifier,
      builder: (context, snapshot, _) {
        return ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 20),
          trailing: SwitchWidget(
            value: snapshot,
            onChanged: (value) => this.notifier.value = value,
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
      },
    );
  }
}

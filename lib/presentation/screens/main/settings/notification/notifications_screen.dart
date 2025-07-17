import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<NotificationCubit>().init();
  }

  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.notification),
      body: BlocBuilder<NotificationCubit, NotificationState>(
        buildWhen: (_, state) => state.maybeWhen(
          refresh: () => false,
          orElse: () => true,
        ),
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            success: (items) => _NotificationListWidget(items: items),
            orElse: () => SizedBox.shrink(),
          );
        },
      ),
      bottomNavigationBar: BottomContainerWidget(
        child: TextButton.icon(
          onPressed: () => NotificationSettingsRoute().push<void>(context),
          iconAlignment: IconAlignment.end,
          label: Text(context.strings.notificationSettings),
          icon: SvgPicture.asset(
            AppIcons.icNotificationSetting,
            width: 16,
            height: 16,
            colorFilter: ColorFilter.mode(Colors.blueAccent, BlendMode.srcATop),
          ),
          style: TextButton.styleFrom(
            foregroundColor: Colors.blueAccent,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            textStyle: context.textStyles.textStyle16.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class _NotificationListWidget extends StatelessWidget {
  const _NotificationListWidget({required this.items});

  final List<NotificationData> items;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NotificationCubit>();

    return RefreshIndicator(
      onRefresh: () async => await cubit.refresh(),
      child: ListView.separated(
        itemCount: items.length,
        separatorBuilder: (_, _) => Divider(height: 20),
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        itemBuilder: (context, index) {
          final item = items[index];

          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ContainerWidget(
                    padding: EdgeInsets.all(4),
                    borderRadius: BorderRadius.circular(10),
                    background: AppColors.greenPrimary,
                    child: Container(),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      item.title,
                      style: context.textStyles.textStyle16.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text('14h', style: context.textStyles.textStyle12),
                ],
              ),
              Text(
                item.subtitle,
                style: context.textStyles.textStyle16.copyWith(
                  color: AppColors.cTextLight,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

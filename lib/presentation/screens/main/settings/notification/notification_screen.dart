import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      appBar: AppBarWidget(
        title: context.strings.notification,
      ),
      body: _NotificationListWidget(),
    );
  }
}

class _NotificationListWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: 5,
      itemBuilder: (context, index) {
        return ListTile(
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ContainerWidget(
                padding: EdgeInsets.all(5),
                borderRadius: BorderRadius.circular(10),
                background: AppColors.greenPrimary,
                child: Container(),
              ),
              SizedBox(
                width: 10,
              ),
              Expanded(
                child: Text(
                  'Due Date',
                  style: context.textStyles.textStyle14.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                '14h',
                style: context.textStyles.textStyle12,
              ),
            ],
          ),
          subtitle: Text(
            'Lorem Ipsum is simply dummy text ',
            style: context.textStyles.textStyle14.copyWith(
              color: AppColors.cTextLight,
            ),
          ),
        );
      },
      separatorBuilder: (BuildContext context, int index) {
        return Divider(
          height: 3,
        );
      },
    );
  }
}

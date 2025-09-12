import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class HomeEventsWidget extends StatelessWidget {
  const HomeEventsWidget({super.key, required this.items});

  final List<Checklist> items;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();

    return HomeSectionWidget(
      icon: AppIcons.icUpcomingEvent,
      title: context.strings.upcomingTasks,
      /*onHeaderTap: () {
        context.read<ThemeCubit>().changeTheme(ThemeType.green);
        ChecklistRoute().go(context);
      },*/
      child: items.isNotEmpty
          ? ListView.separated(
              itemCount: items.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = items[index];

                return InkWell(
                  onTap: () => cubit.onCompleteTask(context, item),
                  child: Row(
                    children: [
                      BorderedContainerWidget(
                        borderRadius: BorderRadius.circular(4),
                        child: Container(),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          item.title,
                          style: context.textStyles.textStyle12,
                        ),
                      ),
                      Text(
                        item.dueDate?.toddMMyyyy('.') ?? '',
                        style: context.textStyles.textStyle10.copyWith(
                          color: AppColors.cTextLight,
                        ),
                      ),
                    ],
                  ),
                );
              },
            )
          : SizedBox(
              height: 100,
              child: Center(
                child: Text(
                  context.strings.noUpcomingTasks,
                  style: context.textStyles.textStyle14.copyWith(
                    color: AppColors.cTextLight,
                  ),
                ),
              ),
            ),
    );
  }
}

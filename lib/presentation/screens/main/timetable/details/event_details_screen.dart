import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class EventDetailsScreen extends StatefulWidget {
  const EventDetailsScreen({super.key});

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EventDetailsCubit>();

    return ScaffoldWidget(
      safeArea: false,
      body: NestedScrollView(
        headerSliverBuilder: (context, _) {
          return [
            CollapsibleAppBar(
              title: context.strings.timetable,
              backgroundImage:
                  "https://images.pexels.com/photos/396547/pexels-photo-396547.jpeg?auto=compress&cs=tinysrgb&h=350",
              expandedHeight: 260,
              expandedForegroundColor: Colors.white,
              collapsedForegroundColor: AppColors.cTextDark,
              actionsBuilder: (context, collapsed) {
                return IconButton(
                  onPressed: () async {},
                  icon: SvgPicture.asset(
                    AppIcons.icEditDropdown,
                    width: 20,
                    height: 20,
                    colorFilter: ColorFilter.mode(
                      collapsed ? AppColors.cTextDark : Colors.white,
                      BlendMode.srcATop,
                    ),
                  ),
                  style: IconButton.styleFrom(minimumSize: const Size(40, 40)),
                );
              },
            ),
          ];
        },
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          child: Column(
            children: [
              const EventHeaderWidget(
                title: 'Music Ceremony',
                date: '18 Nov 2023, 5:00 AM-6:00 AM',
                description:
                    'Organizing a music ceremony can be a wonderful event, whether it\'s a small private gathering or a large public event. Here are some essential steps and considerations to help you plan a successful music ceremony',
              ),
              const SizedBox(height: 24),
              ListView.builder(
                itemCount: cubit.eventActivityList.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (_, index) {
                  final activity = cubit.eventActivityList[index];
                  return EventActivityCardWidget(
                    title: activity.title,
                    date: activity.date,
                    description: activity.description,
                    initiallyExpanded: true,
                  );
                },
              ),
              const SizedBox(height: 24),
              TextButton(
                onPressed: () {},
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Theme.of(context).primaryColor),
                      ),
                      child: Icon(
                        Icons.add,
                        size: 16,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      context.strings.addNewActivity,
                      style: context.textStyles.textStyle16.copyWith(
                        color: Theme.of(context).primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

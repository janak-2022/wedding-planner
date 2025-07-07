import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class EventDetailsScreen extends StatefulWidget {
  const EventDetailsScreen({super.key});

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<EventDetailsCubit>().init(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EventDetailsCubit>();

    return ScaffoldWidget(
      safeArea: false,
      body: BlocBuilder<EventDetailsCubit, EventDetailsState>(
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            success: (data) {
              final timeSlot = data.date?.formatFullDateSlot(
                startTime: data.startTime,
                endTime: data.endTime,
              );

              return NestedScrollView(
                headerSliverBuilder: (context, _) {
                  return [
                    CollapsibleAppBar(
                      title: context.strings.timetable,
                      backgroundImage: data.cover,
                      expandedHeight: 260,
                      expandedForegroundColor: Colors.white,
                      collapsedForegroundColor: AppColors.cTextDark,
                    ),
                  ];
                },
                body: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      EventDetailsWidget(
                        title: data.name,
                        date: timeSlot ?? context.strings.notAssigned,
                        description: data.note,
                        onEditEvent: () => cubit.onEventDetails(context, data),
                      ),
                      const SizedBox(height: 20),
                      ListView.builder(
                        itemCount: data.activity.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.zero,
                        itemBuilder: (_, index) {
                          final item = data.activity[index];

                          final timeSlot = item.date?.formatSlot(
                            startTime: item.startTime,
                            endTime: item.endTime,
                          );

                          return EventActivityDetailsWidget(
                            index: index,
                            length: data.activity.length,
                            name: item.name,
                            date: timeSlot ?? context.strings.notAssigned,
                            note: item.note,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
            orElse: () => SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

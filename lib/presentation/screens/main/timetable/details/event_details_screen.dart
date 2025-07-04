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
                        date: '18 Nov 2023, 5:00 AM-6:00 AM',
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

                          return EventActivityDetailsWidget(
                            title: item.name,
                            date: item.date?.todMMMYyyy() ?? '',
                            description: item.note,
                            initiallyExpanded: true,
                          );
                        },
                      ),
                      const SizedBox(height: 24),
                      TextButton.icon(
                        label: Text(context.strings.addNewActivity),
                        icon: Icon(Icons.add_circle_outline),
                        style: TextButton.styleFrom(
                          foregroundColor: Theme.of(context).primaryColor,
                          textStyle: context.textStyles.textStyle16.copyWith(
                            fontWeight: FontWeight.w500,
                            height: 1.5,
                          ),
                          iconSize: 20,
                        ),
                        onPressed: () {},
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

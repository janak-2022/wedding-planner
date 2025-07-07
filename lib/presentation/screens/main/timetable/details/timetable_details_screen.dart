import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class TimetableDetailsScreen extends StatefulWidget {
  const TimetableDetailsScreen({super.key});

  @override
  State<TimetableDetailsScreen> createState() => _TimetableDetailsScreenState();
}

class _TimetableDetailsScreenState extends State<TimetableDetailsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<TimetableDetailsCubit>().init(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TimetableDetailsCubit>();

    return ScaffoldWidget(
      safeArea: false,
      bottomNavigationBar: BottomContainerWidget(
        child: BlocBuilder<TimetableDetailsCubit, TimetableDetailsState>(
          builder: (context, state) {
            return state.maybeWhen(
              success: (data) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton.icon(
                      label: Text(context.strings.deleteEvent),
                      icon: SvgPicture.asset(
                        AppIcons.icDelete,
                        width: 18,
                        height: 18,
                        colorFilter: ColorFilter.mode(
                          AppColors.cRed,
                          BlendMode.srcIn,
                        ),
                      ),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.cRed,
                        textStyle: context.textStyles.textStyle16.copyWith(
                          fontWeight: FontWeight.w500,
                          height: 1.5,
                        ),
                        iconColor: AppColors.cRed,
                      ),
                      onPressed: () => cubit.onDeleteEvent(context, data),
                    ),
                  ],
                );
              },
              orElse: () => SizedBox.shrink(),
            );
          },
        ),
      ),
      body: BlocBuilder<TimetableDetailsCubit, TimetableDetailsState>(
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
                      cover: data.cover,
                      expandedHeight: 260,
                      expandedForegroundColor: Colors.white,
                      collapsedForegroundColor: AppColors.cTextDark,
                      onBack: () => context.pop(data),
                    ),
                  ];
                },
                body: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 20,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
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

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class TimetablesScreen extends StatefulWidget {
  @override
  State<TimetablesScreen> createState() => _TimetablesScreenState();
}

class _TimetablesScreenState extends State<TimetablesScreen> {
  @override
  void initState() {
    super.initState();
    context.read<TimetablesCubit>().init();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TimetablesCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.timetable),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        heroTag: context.strings.timetable,
        onPressed: ()=> cubit.onCreateTimetable(context),
      ),
      body: BlocBuilder<TimetablesCubit, TimetablesState>(
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => _buildLoadingWidget(),
            success: () => ValueListenableBuilder<List<TimetableEventData>>(
              valueListenable: cubit.events,
              builder: (context, events, _) {
                if (events.isEmpty) {
                  return _buildEmptyState();
                }

                return SingleChildScrollView(
                  child: Column(
                    children: [
                      TimetableGridWidget(
                        events: events,
                        onEventTap: (event) => cubit.onEventDetails(context, id: event.id),
                      ),
                      _buildInfoSection(),
                    ],
                  ),
                );
              },
            ),
            failed: (message) => _buildErrorWidget(message),
            orElse: () => SizedBox.shrink(),
          );
        },
      ),
    );
  }

  Widget _buildLoadingWidget() {
    return Center(
      child: LoadingWidget(),
    );
  }

  Widget _buildErrorWidget(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: AppColors.cTextLight,
          ),
          SizedBox(height: 16),
          Text(
            message,
            style: context.textStyles.textStyle16.copyWith(
              color: AppColors.cTextLight,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.schedule,
              size: 80,
              color: AppColors.cTextLight,
            ),
            SizedBox(height: 24),
            Text(
              'No Events Scheduled',
              style: context.textStyles.textStyle20.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.cTextDark,
              ),
            ),
            SizedBox(height: 12),
            Text(
              'Add your wedding ceremony events to create your perfect timeline.',
              style: context.textStyles.textStyle14.copyWith(
                color: AppColors.cTextLight,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      child: ContainerWidget(
        background: AppColors.cYellowColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        child: Row(
          children: [
            Icon(
              Icons.lightbulb,
              color: AppColors.cYellowColor,
              size: 20,
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'Lorem Ipsum is simply dummy text of the printing and typesetting industry.',
                style: context.textStyles.textStyle10.copyWith(
                  color: AppColors.cTextLight,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

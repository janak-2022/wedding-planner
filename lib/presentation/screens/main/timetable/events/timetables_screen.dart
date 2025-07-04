import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:perfect_wedding_planner/index.dart';

class TimetablesScreen extends StatefulWidget {
  @override
  State<TimetablesScreen> createState() => _TimetablesScreenState();
}

class _TimetablesScreenState extends State<TimetablesScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TimetablesCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.timetable),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        heroTag: context.strings.timetable,
        onPressed: () => cubit.onCreateTimetable(context),
      ),
      body: BlocBuilder<TimetablesCubit, TimetablesState>(
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => _buildLoadingWidget(),
            success: () => _buildPagedList(cubit),
            failed: (message) => _buildErrorWidget(message),
            orElse: () => SizedBox.shrink(),
          );
        },
      ),
    );
  }

  Widget _buildPagedList(TimetablesCubit cubit) {
    return PagingListener(
      controller: cubit.pagination,
      builder: (context, state, fetchNextPage) {
        return PagedListView<int, Timetable>.separated(
          state: state,
          fetchNextPage: fetchNextPage,
          separatorBuilder: (_, __) => SizedBox(height: 16),
          padding: EdgeInsets.all(20),
          builderDelegate: PagedChildBuilderDelegate(
            itemBuilder: (context, timetable, index) {
              return InkWell(
                splashColor: Colors.transparent,
                onTap: () => cubit.onEventDetails(context, id: timetable.id),
                child: _TimetableCardWidget(timetable: timetable),
              );
            },
            noItemsFoundIndicatorBuilder: (_) {
              return _buildEmptyState();
            },
            firstPageErrorIndicatorBuilder: (_) {
              return _buildErrorWidget('Failed to load timetables');
            },
            newPageErrorIndicatorBuilder: (_) {
              return _buildErrorWidget('Failed to load more timetables');
            },
            firstPageProgressIndicatorBuilder: (_) {
              return _buildLoadingWidget();
            },
            newPageProgressIndicatorBuilder: (_) {
              return Padding(
                padding: EdgeInsets.all(16),
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              );
            },
          ),
        );
      },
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
}

class _TimetableCardWidget extends StatelessWidget {
  const _TimetableCardWidget({required this.timetable});

  final Timetable timetable;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (timetable.image.isNotEmpty)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                timetable.image,
                width: double.infinity,
                height: 120,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: double.infinity,
                    height: 120,
                    color: AppColors.cTextLight.withValues(alpha: 0.1),
                    child: Icon(
                      Icons.image,
                      size: 40,
                      color: AppColors.cTextLight,
                    ),
                  );
                },
              ),
            ),
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  timetable.name,
                  style: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.cTextDark,
                  ),
                ),
                SizedBox(height: 8),
                if (timetable.note.isNotEmpty)
                  Text(
                    timetable.note,
                    style: context.textStyles.textStyle14.copyWith(
                      color: AppColors.cTextLight,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                SizedBox(height: 12),
                Row(
                  children: [
                    if (timetable.date != null)
                      Expanded(
                        child: Row(
                          children: [
                            Icon(
                              Icons.calendar_today,
                              size: 16,
                              color: AppColors.cTextLight,
                            ),
                            SizedBox(width: 4),
                            Text(
                              '${timetable.date!.day}/${timetable.date!.month}/${timetable.date!.year}',
                              style: context.textStyles.textStyle12.copyWith(
                                color: AppColors.cTextLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                    if (timetable.startTime != null)
                      Expanded(
                        child: Row(
                          children: [
                            Icon(
                              Icons.access_time,
                              size: 16,
                              color: AppColors.cTextLight,
                            ),
                            SizedBox(width: 4),
                            Text(
                              '${timetable.startTime!.hour}:${timetable.startTime!.minute.toString().padLeft(2, '0')}',
                              style: context.textStyles.textStyle12.copyWith(
                                color: AppColors.cTextLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

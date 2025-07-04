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
      body: _TimetableListWidget(),
    );
  }
}

class _TimetableListWidget extends StatelessWidget {
  const _TimetableListWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TimetablesCubit>();

    return PagingListener(
      controller: cubit.pagination,
      builder: (context, state, fetchNextPage) {
        return PagedGridView<int, Timetable>(
          state: state,
          fetchNextPage: fetchNextPage,
          padding: EdgeInsets.all(20),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 1,
          ),
          builderDelegate: PagedChildBuilderDelegate(
            itemBuilder: (context, timetable, index) {
              return InkWell(
                splashColor: Colors.transparent,
                onTap: () => cubit.onEventDetails(context, id: timetable.id),
                child: _TimetableCardWidget(timetable: timetable),
              );
            },
            noItemsFoundIndicatorBuilder: (_) => EmptyPageErrorWidget(
              title: context.strings.erTimetableEmptyTitle,
              message: context.strings.erTimetableEmptyMessage,
            ),
            firstPageErrorIndicatorBuilder: (_) => FirstPageErrorWidget(
              onRetry: () => cubit.pagination.value.reset(),
            ),
            newPageErrorIndicatorBuilder: (_) => NextPageErrorWidget(
              onRetry: () => cubit.pagination.value.reset(),
            ),
            firstPageProgressIndicatorBuilder: (_) => Center(child: LoadingWidget()),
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
}

class _TimetableCardWidget extends StatelessWidget {
  const _TimetableCardWidget({required this.timetable});

  final Timetable timetable;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              timetable.image,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  color: AppColors.cTextLight.withValues(alpha: 0.1),
                  child: Icon(Icons.image_outlined, size: 80, color: AppColors.cInputIcon),
                );
              },
            ),
          ),
        ),
        SizedBox(height: 10),
        Text(
          timetable.name,
          style: context.textStyles.textStyle14.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.cTextDark,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 6),
        SizedBox(
          height: 32,
          child: Text(
            timetable.note.isNotEmpty ? timetable.note * 6 : '-',
            style: context.textStyles.textStyle12.copyWith(color: AppColors.cTextLight),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

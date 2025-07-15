import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:perfect_wedding_planner/index.dart';

class TimetablesScreen extends StatelessWidget {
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
        return RefreshIndicator(
          onRefresh: () async => cubit.pagination.refresh(),
          child: PagedGridView<int, Timetable>(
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
              itemBuilder: (context, timetable, index) => InkWell(
                splashColor: Colors.transparent,
                onTap: () => cubit.onEventDetails(context, id: timetable.id),
                child: _TimetableCardWidget(item: timetable),
              ),
              noItemsFoundIndicatorBuilder: (_) => Center(
                child: NoDataFoundWidget(
                  image: AppImages.imgNoTimetableData,
                  title: context.strings.noTimetableTitle,
                  description: context.strings.noTimetableDescription,
                ),
              ),
              firstPageErrorIndicatorBuilder: (_) => FirstPageErrorWidget(
                onRetry: () => cubit.pagination.refresh(),
              ),
              newPageErrorIndicatorBuilder: (_) => NextPageErrorWidget(
                onRetry: () => cubit.pagination.refresh(),
              ),
              firstPageProgressIndicatorBuilder: (_) => LoadingWidget(),
              newPageProgressIndicatorBuilder: (_) => LoadingWidget(),
            ),
          ),
        );
      },
    );
  }
}

class _TimetableCardWidget extends StatelessWidget {
  const _TimetableCardWidget({required this.item});

  final Timetable item;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: CachedNetworkImage(
              imageUrl: item.cover,
              fit: BoxFit.cover,
              height: double.infinity,
              width: double.infinity,
              cacheKey: item.cover,
              cacheManager: CachedNetworkImageProvider.defaultCacheManager,
              fadeInDuration: const Duration(milliseconds: 200),
              fadeOutDuration: const Duration(milliseconds: 200),
              progressIndicatorBuilder: (context, url, downloadProgress) {
                return Center(child: LoadingWidget());
              },
              errorWidget: (context, url, error) {
                return Container(
                  color: AppColors.cTextLight.withValues(alpha: 0.1),
                  child: Center(
                    child: SvgPicture.asset(
                      AppIcons.icImagePlaceholder,
                      width: 100,
                      fit: BoxFit.fitWidth,
                      colorFilter: ColorFilter.mode(
                        AppColors.cTextLight.withValues(alpha: 0.5),
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        SizedBox(height: 8),
        Text(
          item.name,
          style: context.textStyles.textStyle14.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.cTextDark,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(
          height: 32,
          child: Text(
            item.note.isNotEmpty ? item.note : '-',
            style: context.textStyles.textStyle12.copyWith(
              color: AppColors.cTextLight,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

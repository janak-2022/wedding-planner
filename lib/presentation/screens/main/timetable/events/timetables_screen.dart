import 'package:cached_network_image/cached_network_image.dart';
import 'package:flexible_grid_view_plus/flexible_grid_view_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class TimetablesScreen extends StatefulWidget {
  @override
  State<TimetablesScreen> createState() => _TimetablesScreenState();
}

class _TimetablesScreenState extends State<TimetablesScreen> {
  @override
  void initState() {
    super.initState();
    context.read<TimetablesCubit>().init(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TimetablesCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.timetable),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        heroTag: context.strings.timetable,
        onPressed: () => cubit.onCreateTimetable(context, null),
      ),
      body: BlocBuilder<TimetablesCubit, TimetablesState>(
        buildWhen: (_, state) => state.maybeWhen(
          refresh: () => false,
          orElse: () => true,
        ),
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            failed: (message) => Center(
              child: FirstPageErrorWidget(
                message: context.strings.erTimetableMessage,
                onRetry: () => cubit.refresh(),
              ),
            ),
            success: (items, templates) {
              if (items.isNotEmpty || templates.isNotEmpty) {
                return _TimetableContentWidget(
                  items: items,
                  templates: templates,
                );
              } else {
                return Center(
                  child: NoDataFoundWidget(
                    image: AppImages.imgNoTimetableData,
                    title: context.strings.noTimetableTitle,
                    description: context.strings.noTimetableDescription,
                  ),
                );
              }
            },
            orElse: () => SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

class _TimetableContentWidget extends StatelessWidget {
  const _TimetableContentWidget({required this.items, required this.templates});

  final List<Timetable> items;
  final List<Timetable> templates;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TimetablesCubit>();

    return RefreshIndicator(
      onRefresh: () async => cubit.refresh(),
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        physics: AlwaysScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _TimetablesWidget(items: items),
            _TemplatesWidget(items: templates),
          ],
        ),
      ),
    );
  }
}

class _TimetablesWidget extends StatelessWidget {
  const _TimetablesWidget({required this.items});

  final List<Timetable> items;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TimetablesCubit>();

    return FlexibleGridViewPlus<Timetable>.builder(
      axisCount: context.isTablet
          ? GridLayoutEnum.threeElementsInRow
          : GridLayoutEnum.twoElementsInRow,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      items: items,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index, item) {
        return _TimetableCardWidget(
          key: ValueKey(item),
          item: item,
          onTap: () => cubit.onEventDetails(context, id: item.id),
        );
      },
    );
  }
}

class _TemplatesWidget extends StatelessWidget {
  const _TemplatesWidget({required this.items});

  final List<Timetable> items;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TimetablesCubit>();

    return items.isNotEmpty
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Row(
                children: [
                  Text(
                    context.strings.chooseTemplate,
                    style: context.textStyles.textStyle16.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(width: 4),
                  InfoIconWidget(
                    size: 16,
                    tooltip: context.strings.infoTimetableChooseTemplate,
                  ),
                ],
              ),
              SizedBox(height: 10),
              FlexibleGridViewPlus<Timetable>.builder(
                axisCount: context.isTablet
                    ? GridLayoutEnum.threeElementsInRow
                    : GridLayoutEnum.twoElementsInRow,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                items: items,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index, item) {
                  return _TimetableCardWidget(
                    key: ValueKey(item),
                    item: item,
                    onTap: () =>
                        cubit.onCreateTimetable(context, item.copyWith(id: '')),
                  );
                },
              ),
            ],
          )
        : SizedBox.shrink();
  }
}

class _TimetableCardWidget extends StatelessWidget {
  const _TimetableCardWidget({
    super.key,
    required this.item,
    required this.onTap,
  });

  final Timetable item;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      onTap: () => onTap.call(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: _CoverImageWidget(image: item.cover),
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
      ),
    );
  }
}

class _CoverImageWidget extends StatelessWidget {
  const _CoverImageWidget({required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    if (image.isNotEmpty) {
      logger.fine(image);

      return CachedNetworkImage(
        imageUrl: image,
        fit: BoxFit.cover,
        height: 150,
        width: double.infinity,
        cacheKey: image,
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
      );
    } else {
      return Container(
        height: 150,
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
    }
  }
}

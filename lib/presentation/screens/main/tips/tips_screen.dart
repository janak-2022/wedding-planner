import 'package:cached_network_image/cached_network_image.dart';
import 'package:flexible_grid_view_plus/flexible_grid_view_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class TipsScreen extends StatefulWidget {
  const TipsScreen({super.key});

  @override
  State<TipsScreen> createState() => _TipsScreenState();
}

class _TipsScreenState extends State<TipsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<TipsCubit>().initTips(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TipsCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.usefulInformation),
      body: BlocBuilder<TipsCubit, TipsState>(
        buildWhen: (_, state) => state.maybeWhen(
          refresh: () => false,
          orElse: () => true,
        ),
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            success: () => ValueListenableBuilder(
              valueListenable: cubit.items,
              builder: (context, snapshot, _) {
                return _NotesListWidget(items: [...snapshot]);
              },
            ),
            failed: () => Center(
              child: FirstPageErrorWidget(
                message: context.strings.erTipsMessage,
                onRetry: () => cubit.initTips(context),
              ),
            ),
            orElse: () => SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

class _NotesListWidget extends StatelessWidget {
  const _NotesListWidget({required this.items});

  final List<Blog> items;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TipsCubit>();

    return RefreshIndicator(
      onRefresh: () async => await cubit.getTips(refresh: true),
      child: FlexibleGridViewPlus<Blog>.builder(
        axisCount: context.isTablet
            ? GridLayoutEnum.threeElementsInRow
            : GridLayoutEnum.twoElementsInRow,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        items: items,
        shrinkWrap: true,
        physics: AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        itemBuilder: (context, index, item) {
          return _TipsCardWidget(
            key: ValueKey(item),
            item: item,
            onTap: () async {
              TipsDetailsRoute(id: item.id).push<Blog>(context).then((result) {
                if (result != null) {
                  cubit.items.value = this.items.updateAt(index, result);
                }
              });
            },
          );
        },
      ),
    );
  }
}

class _TipsCardWidget extends StatelessWidget {
  const _TipsCardWidget({
    super.key,
    required this.item,
    required this.onTap,
  });

  final Blog item;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TipsCubit>();

    return InkWell(
      splashColor: Colors.transparent,
      onTap: () => onTap.call(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Stack(
              alignment: Alignment.topRight,
              children: [
                _CoverImageWidget(image: item.cover),
                Container(
                  height: 150,
                  width: double.infinity,
                  color: Colors.black.withValues(alpha: 0.3),
                ),
                IconButton(
                  onPressed: () => cubit.onFavourite(context, item),
                  icon: SvgPicture.asset(
                    item.favorite
                        ? AppIcons.icHeartFill
                        : AppIcons.icHeartOutline,
                    colorFilter: ColorFilter.mode(
                      item.favorite ? AppColors.greenPrimary : Colors.white,
                      BlendMode.srcATop,
                    ),
                  ),
                  style: IconButton.styleFrom(
                    minimumSize: const Size(40, 40),
                    padding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 8),
          Text(
            item.title,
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
              item.description.isNotEmpty ? item.description : '-',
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

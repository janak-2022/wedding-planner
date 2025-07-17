import 'package:cached_network_image/cached_network_image.dart';
import 'package:flexible_grid_view_plus/flexible_grid_view_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  @override
  void initState() {
    super.initState();
    context.read<GalleryCubit>().init(context);
  }

  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.selectImage),
      body: BlocBuilder<GalleryCubit, GalleryState>(
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            success: (items) {
              return Stack(
                children: [
                  Positioned.fill(child: _GalleryContentWidget(items: items)),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: _ImagePickerWidget(),
                  ),
                ],
              );
            },
            orElse: () => SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

class _GalleryContentWidget extends StatelessWidget {
  const _GalleryContentWidget({required this.items});

  final List<GalleryImage> items;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GalleryCubit>();

    return FlexibleGridViewPlus<GalleryImage>.builder(
      axisCount: context.isTablet
          ? GridLayoutEnum.threeElementsInRow
          : GridLayoutEnum.twoElementsInRow,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      items: items,
      padding: EdgeInsets.fromLTRB(20, 20, 20, 150),
      itemBuilder: (context, index, item) {
        return InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            cubit.selected.value = item.path;
            context.pop(item.path);
          },
          child: _CoverImageWidget(key: ValueKey(item), item: item),
        );
      },
    );
  }
}

class _CoverImageWidget extends StatelessWidget {
  const _CoverImageWidget({super.key, required this.item});

  final GalleryImage item;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GalleryCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.selected,
      child: AspectRatio(
        aspectRatio: 1 / 1,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: CachedNetworkImage(
            imageUrl: item.path,
            fit: BoxFit.cover,
            cacheKey: item.id,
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
      builder: (context, snapshot, child) {
        return Stack(
          children: [
            child ?? SizedBox.shrink(),
            snapshot == item.path
                ? Padding(
                    padding: const EdgeInsets.all(6),
                    child: SvgPicture.asset(
                      AppIcons.icCheckboxSelected,
                      width: 26,
                      height: 26,
                    ),
                  )
                : SizedBox.shrink(),
          ],
        );
      },
    );
  }
}

class _ImagePickerWidget extends StatelessWidget {
  const _ImagePickerWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GalleryCubit>();

    return Material(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      child: ContainerWidget(
        background: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 60),
        child: Wrap(
          spacing: 60,
          children: [
            InkWell(
              onTap: () => cubit.onTakeImage(
                context,
                source: MediaType.gallery,
              ),
              splashColor: Colors.transparent,
              child: _ImagePickerTypeWidget(
                title: context.strings.upload,
                icon: AppIcons.icImagePlaceholder,
              ),
            ),
            InkWell(
              onTap: () => cubit.onTakeImage(
                context,
                source: MediaType.camera,
              ),
              splashColor: Colors.transparent,
              child: _ImagePickerTypeWidget(
                title: context.strings.takePhoto,
                icon: AppIcons.icCamera,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ImagePickerTypeWidget extends StatelessWidget {
  const _ImagePickerTypeWidget({required this.title, required this.icon});

  final String title;
  final String icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 64,
          height: 64,
          child: ContainerWidget(
            background: AppColors.greenPrimary,
            padding: EdgeInsets.all(14),
            borderRadius: BorderRadius.circular(60),
            child: SvgPicture.asset(
              icon,
              colorFilter: ColorFilter.mode(
                Colors.white,
                BlendMode.srcATop,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          title,
          style: context.textStyles.textStyle14.copyWith(
            color: AppColors.cTextDark,
            height: 1,
          ),
        ),
      ],
    );
  }
}

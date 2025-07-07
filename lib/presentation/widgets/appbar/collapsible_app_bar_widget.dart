import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class CollapsibleAppBar extends StatefulWidget {
  const CollapsibleAppBar({
    super.key,
    required this.title,
    required this.cover,
    this.expandedHeight = 260,
    this.actions,
    this.onBack,
    this.collapsedForegroundColor = AppColors.cTextDark,
    this.expandedForegroundColor = Colors.white,
    this.actionsBuilder,
  });

  final String title;
  final String cover;
  final double expandedHeight;
  final Widget? actions;
  final VoidCallback? onBack;
  final Color collapsedForegroundColor;
  final Color expandedForegroundColor;
  final Widget Function(BuildContext context, bool collapsed)? actionsBuilder;

  @override
  State<CollapsibleAppBar> createState() => _CollapsibleAppBarState();
}

class _CollapsibleAppBarState extends State<CollapsibleAppBar> {
  final ValueNotifier<bool> isCollapsed = ValueNotifier(false);

  @override
  void dispose() {
    isCollapsed.dispose();
    super.dispose();
  }

  void _updateCollapseState(BuildContext context, BoxConstraints constraints) {
    final top = constraints.biggest.height;
    final collapsed =
        top <= kToolbarHeight + MediaQuery.of(context).padding.top + 10;
    if (isCollapsed.value != collapsed) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        isCollapsed.value = collapsed;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      expandedHeight: widget.expandedHeight,
      automaticallyImplyLeading: false,
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      leading: ValueListenableBuilder<bool>(
        valueListenable: isCollapsed,
        builder: (_, collapsed, __) {
          return IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            color: collapsed
                ? widget.collapsedForegroundColor
                : widget.expandedForegroundColor,
            onPressed: widget.onBack ?? context.pop,
          );
        },
      ),
      title: ValueListenableBuilder<bool>(
        valueListenable: isCollapsed,
        builder: (_, collapsed, __) {
          return Text(
            widget.title,
            style: context.textStyles.textStyle24.copyWith(
              fontWeight: FontWeight.w600,
              color: collapsed
                  ? widget.collapsedForegroundColor
                  : widget.expandedForegroundColor,
            ),
          );
        },
      ),
      actions: widget.actionsBuilder != null
          ? [
              ValueListenableBuilder<bool>(
                valueListenable: isCollapsed,
                builder: (_, collapsed, __) =>
                    widget.actionsBuilder!(context, collapsed),
              ),
            ]
          : null,
      flexibleSpace: LayoutBuilder(
        builder: (context, constraints) {
          _updateCollapseState(context, constraints);
          return FlexibleSpaceBar(
            collapseMode: CollapseMode.parallax,
            background: isCollapsed.value
                ? null
                : _CoverImageWidget(image: widget.cover),
          );
        },
      ),
    );
  }
}

class _CoverImageWidget extends StatelessWidget {
  const _CoverImageWidget({required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    logger.fine('*****************************');
    logger.fine(image);
    logger.fine('*****************************');
    if (image.isEmpty) {
      return DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.black26, Colors.black12],
          ),
        ),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.only(top: 100),
          child: Icon(Icons.image_outlined, size: 100, color: Colors.white),
        ),
      );
    } else if (image.isLocalFile) {
      return Image.file(
        File(image),
        fit: BoxFit.cover,
        height: double.infinity,
        width: double.infinity,
        errorBuilder: (context, error, stackTrace) {
          return DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.black26, Colors.black12],
              ),
            ),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.only(top: 100),
              child: Icon(Icons.image_outlined, size: 100, color: Colors.white),
            ),
          );
        },
      );
    } else {
      return CachedNetworkImage(
        imageUrl: image,
        cacheManager: CachedNetworkImageProvider.defaultCacheManager,
        fit: BoxFit.cover,
        height: double.infinity,
        width: double.infinity,
        cacheKey: image,
        progressIndicatorBuilder: (context, url, downloadProgress) {
          return Center(child: LoadingWidget());
        },
        errorWidget: (context, url, error) {
          return DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.black26, Colors.black12],
              ),
            ),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.only(top: 100),
              child: Icon(Icons.image_outlined, size: 100, color: Colors.white),
            ),
          );
        },
      );
    }
  }
}

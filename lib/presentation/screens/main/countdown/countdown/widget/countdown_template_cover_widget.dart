import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownTemplateCoverWidget extends StatelessWidget {
  const CountdownTemplateCoverWidget({
    super.key,
    required this.item,
    required this.content,
    required this.onPressed,
  });

  final Countdown item;
  final Widget content;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Stack(
        children: [
          Positioned.fill(
            child: CachedNetworkImage(
              imageUrl: item.cover,
              fit: BoxFit.cover,
              cacheKey: item.cover,
              cacheManager: CachedNetworkImageProvider.defaultCacheManager,
              progressIndicatorBuilder: (_, _, _) {
                return Center(child: LoadingWidget());
              },
              errorWidget: (_, _, _) => Container(
                width: double.infinity,
                child: Icon(
                  Icons.image_outlined,
                  size: 100,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.5),
                  ],
                ),
              ),
            ),
          ),
          Positioned.fill(child: content),
          // Align(
          //   alignment: Alignment.topRight,
          //   child: IconButton(
          //     onPressed: onPressed,
          //     icon: SvgPicture.asset(
          //       AppIcons.icEditCountdown,
          //       width: 28,
          //       height: 28,
          //     ),
          //     style: IconButton.styleFrom(
          //       minimumSize: const Size(42, 42),
          //       padding: EdgeInsets.all(14),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownTemplateWidget2 extends StatelessWidget {
  const CountdownTemplateWidget2({super.key, required this.item});

  final Countdown item;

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
        ],
      ),
    );
  }
}

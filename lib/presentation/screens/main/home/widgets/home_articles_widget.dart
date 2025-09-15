import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class HomeArticlesWidget extends StatelessWidget {
  const HomeArticlesWidget({super.key, required this.items});

  final List<Blog> items;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 94,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(right: 12),
            child: _ArticleCardWidget(item: items[index]),
          );
        },
      ),
    );
  }
}

class _ArticleCardWidget extends StatelessWidget {
  const _ArticleCardWidget({required this.item});

  final Blog item;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      /*onTap: () => TipsDetailsRoute(id: item.id).push<Blog>(context),*/
      child: SizedBox(
        width: 320,
        child: ContainerWidget(
          background: Colors.white,
          padding: EdgeInsets.all(10),
          borderRadius: BorderRadius.circular(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: CachedNetworkImage(
                  imageUrl: item.cover,
                  cacheManager: CachedNetworkImageProvider.defaultCacheManager,
                  fit: BoxFit.cover,
                  width: 74,
                  height: 74,
                  cacheKey: item.cover,
                  progressIndicatorBuilder: (context, url, downloadProgress) {
                    return Center(child: LoadingWidget());
                  },
                  errorWidget: (context, url, error) {
                    return Container(
                      width: 74,
                      height: 74,
                      color: AppColors.cTabBackground,
                      child: Icon(
                        Icons.image_outlined,
                        color: Colors.black26,
                        size: 46,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      height: context.textStyles.textStyle16.fontSize! * 2.8,
                      child: Text(
                        item.title,
                        style: context.textStyles.textStyle16,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      context.strings.by.format([item.author]),
                      style: context.textStyles.textStyle12.copyWith(
                        color: AppColors.cTextLight,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

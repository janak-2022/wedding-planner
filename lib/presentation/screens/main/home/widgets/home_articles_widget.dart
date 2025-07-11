import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class HomeArticlesWidget extends StatelessWidget {
  const HomeArticlesWidget({super.key, required this.items});

  final List<Timetable> items;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 94,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 4,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(right: 12),
            child: _ArticleCardWidget(),
          );
        },
      ),
    );
  }
}

class _ArticleCardWidget extends StatelessWidget {
  const _ArticleCardWidget();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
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
              child: Image.asset(
                AppImages.imgIntro1,
                width: 74,
                height: 74,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Collectivity Plays the Music of Jimi',
                    style: context.textStyles.textStyle16,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'By Maries',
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
    );
  }
}

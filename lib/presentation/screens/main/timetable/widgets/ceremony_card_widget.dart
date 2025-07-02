import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class CeremonyCardWidget extends StatelessWidget {
  const CeremonyCardWidget({
    super.key,
    required this.title,
    required this.description,
    required this.imageUrl,
    this.onTap,
  });

  final String title;
  final String description;
  final String imageUrl;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(5),
      child: ContainerWidget(
        background: Colors.white,
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image section
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.cDivider,
                ),
                child: imageUrl.isNotEmpty
                    ? Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: AppColors.cDivider,
                            child: Icon(
                              Icons.image,
                              size: 40,
                              color: AppColors.cTextLight,
                            ),
                          );
                        },
                      )
                    : Icon(
                        Icons.image,
                        size: 40,
                        color: AppColors.cTextLight,
                      ),
              ),
            ),
            // Content section
            SizedBox(
              height: 8,
            ),
            Text(
              title,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 15,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 4),
            Text(
              description,
              style: context.textStyles.textStyle12.copyWith(
                color: AppColors.cTextLight,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

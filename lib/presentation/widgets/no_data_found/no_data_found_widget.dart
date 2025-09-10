import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class NoDataFoundWidget extends StatelessWidget {
  const NoDataFoundWidget({
    super.key,
    required this.image,
    required this.title,
    required this.description,
    this.onRetry,
  });

  final String image;
  final String title;
  final String description;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SvgPicture.asset(image),
        const SizedBox(height: 10),
        Text(
          title,
          style: context.textStyles.textStyle20.copyWith(
            fontWeight: FontWeight.w700,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(
          description,
          style: context.textStyles.textStyle12.copyWith(
            color: AppColors.cTextLight,
          ),
          textAlign: TextAlign.center,
        ),
        ...onRetry != null
            ? [
                const SizedBox(height: 12),
                TextButton(
                  onPressed: onRetry,
                  child: Text(context.strings.retry),
                ),
              ]
            : [],
      ],
    );
  }
}

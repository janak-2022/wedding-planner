import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class NoDataFoundWidget extends StatelessWidget {
  const NoDataFoundWidget({
    super.key,
    required this.image,
    required this.title,
    required this.description,
  });

  final String image;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(image),
          const SizedBox(height: 10),
          Text(
            title,
            style: context.textStyles.textStyle20.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            description,
            style: context.textStyles.textStyle16.copyWith(
              color: AppColors.cTextLight,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class FooterLogoContent extends StatelessWidget {
  const FooterLogoContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(AppIcons.icDrawerAppLogo),
        const SizedBox(width: 10),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.strings.appName,
              textAlign: TextAlign.center,
              style: context.textStyles.textStyle14.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Row(
              children: [
                Text(
                  context.strings.madeWith,
                  style: context.textStyles.textStyle12,
                ),
                SizedBox(width: 3),
                Icon(
                  Icons.favorite,
                  color: AppColors.greenPrimary,
                  size: 14,
                ),
                SizedBox(width: 3),
                Text(
                  context.strings.inMunich,
                  style: context.textStyles.textStyle12,
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

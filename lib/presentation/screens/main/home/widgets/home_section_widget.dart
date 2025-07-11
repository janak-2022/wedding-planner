import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class HomeSectionWidget extends StatelessWidget {
  const HomeSectionWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.child,
    this.onHeaderTap,
  });

  final String icon;
  final String title;
  final Widget child;
  final VoidCallback? onHeaderTap;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      background: Colors.white,
      padding: EdgeInsets.zero,
      borderRadius: BorderRadius.circular(10),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            child: InkWell(
              splashColor: Colors.white,
              onTap: onHeaderTap,
              child: Row(
                children: [
                  ContainerWidget(
                    background: AppColors.cTabBackground,
                    padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    borderRadius: BorderRadius.circular(30),
                    child: SizedBox(
                      width: 16,
                      height: 14,
                      child: SvgPicture.asset(icon),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      title,
                      style: context.textStyles.textStyle14.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  onHeaderTap != null
                      ? Transform.rotate(
                          angle: -math.pi / 1,
                          child: Icon(
                            Icons.arrow_back_ios_new_rounded,
                            size: 18,
                            color: AppColors.cInputIcon,
                          ),
                        )
                      : SizedBox.shrink(),
                ],
              ),
            ),
          ),
          Divider(),
          child,
        ],
      ),
    );
  }
}

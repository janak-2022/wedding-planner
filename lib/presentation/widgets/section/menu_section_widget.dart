import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class BuildMenuSection extends StatelessWidget {
  const BuildMenuSection({required this.items});

  final List<Widget> items;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child: Column(children: items),
    );
  }
}

class BuildMenuItem extends StatelessWidget {
  const BuildMenuItem({
    required this.label,
    required this.icon,
    this.onMenuTap,
  });

  final String label;
  final String icon;
  final VoidCallback? onMenuTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onMenuTap,
      dense: true,
      leading: SvgPicture.asset(icon),
      title: Text(
        label,
        style: context.textStyles.textStyle16.copyWith(
          color: AppColors.cTextLight,
        ),
      ),
      style: ListTileStyle.drawer,
      contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      trailing: Transform.rotate(
        angle: -math.pi / 1,
        child: Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 18,
          color: AppColors.cTextLight,
        ),
      ),
    );
  }
}

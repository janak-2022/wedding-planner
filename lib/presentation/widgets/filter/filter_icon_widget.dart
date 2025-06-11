import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class FilterIconWidget extends StatelessWidget {
  const FilterIconWidget();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withAlpha(40),
        borderRadius: BorderRadius.circular(26),
      ),
      padding: EdgeInsets.symmetric(vertical: 4, horizontal: 16),
      child: SvgPicture.asset(
        AppIcons.icFilter,
        colorFilter: ColorFilter.mode(
          Theme.of(context).primaryColorDark,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class PremiumContentWidget extends StatelessWidget {
  const PremiumContentWidget({
    required this.icon,
    required this.message,
    required this.button,
  });

  final String icon;
  final String message;
  final Widget button;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      padding: const EdgeInsets.all(12),
      background: Colors.white,
      child: Row(
        children: [
          SvgPicture.asset(icon),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: context.textStyles.textStyle12.copyWith(
                color: AppColors.cTextLight,
              ),
            ),
          ),
          const SizedBox(width: 20),
          button,
        ],
      ),
    );
  }
}

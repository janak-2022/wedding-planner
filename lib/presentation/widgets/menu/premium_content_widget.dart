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
    this.buttonPadding,
    required this.onTap,
  });

  final String icon;
  final String message;
  final String button;
  final EdgeInsets? buttonPadding;
  final VoidCallback onTap;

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
          ElevatedButton(
            onPressed: onTap,
            child: Text(button),
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: AppColors.greenPrimary,
              minimumSize: const Size(0, 0),
              padding:
                  buttonPadding ??
                  EdgeInsets.symmetric(vertical: 4, horizontal: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              textStyle: context.textStyles.textStyle14.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

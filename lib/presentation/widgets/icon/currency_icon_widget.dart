import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class CurrencyIconWidget extends StatelessWidget {
  const CurrencyIconWidget({super.key, this.size = 24, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return ProfileBuilderWidget(
      builder: (context, data) {
        return SizedBox(
          width: size,
          height: size,
          child: Text(
            data.getCurrency().symbol,
            style: context.textStyles.textStyle.copyWith(
              fontSize: size,
              height: 1,
              color: color ?? AppColors.cInputIcon,
            ),
            textAlign: TextAlign.center,
          ),
        );
      },
    );
  }
}

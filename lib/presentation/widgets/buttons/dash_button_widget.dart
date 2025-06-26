import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class DashButtonWidget extends StatelessWidget {
  const DashButtonWidget({
    super.key,
    required this.text,
    this.prefixIcon,
    this.autoResize = true,
    this.borderColor,
    this.foregroundColor,
    required this.onPressed,
  });

  final String text;
  final bool autoResize;
  final Widget? prefixIcon;
  final Color? borderColor;
  final Color? foregroundColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      options: RoundedRectDottedBorderOptions(
        radius: Radius.circular(10),
        borderPadding: EdgeInsets.zero,
        padding: EdgeInsets.zero,
        strokeWidth: 1.5,
        color: borderColor ?? Theme.of(context).primaryColor,
        dashPattern: [10, 5],
      ),
      child: SizedBox(
        width: autoResize ? null : double.infinity,
        child: TextButton.icon(
          label: Text(text),
          icon: prefixIcon,
          style: TextButton.styleFrom(
            foregroundColor: foregroundColor ?? Theme.of(context).primaryColorDark,
            textStyle: context.textStyles.textStyle16.copyWith(
              fontWeight: FontWeight.w600,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            tapTargetSize: MaterialTapTargetSize.padded,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          ),
          onPressed: onPressed,
        ),
      ),
    );
  }
}

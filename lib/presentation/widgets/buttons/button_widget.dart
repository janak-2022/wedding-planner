import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

enum ButtonSize { small, medium, large }

enum ButtonState { enable, disable, loading }

class ButtonWidget extends StatelessWidget {
  const ButtonWidget({
    required this.text,
    required this.onPressed,
    super.key,
    this.size = ButtonSize.large,
    this.state = ButtonState.enable,
    this.autoResize = true,
    this.borderRadius,
    this.foregroundColor,
    this.backgroundColor,
    this.elevation = 0,
    this.padding = const EdgeInsets.symmetric(horizontal: 30),
  });

  final String text;
  final VoidCallback? onPressed;
  final ButtonSize size;
  final ButtonState state;
  final bool autoResize;
  final BorderRadius? borderRadius;
  final Color? foregroundColor;
  final Color? backgroundColor;
  final double elevation;
  final EdgeInsets padding;

  double _getHeight() {
    switch (size) {
      case ButtonSize.small:
        return 26;
      case ButtonSize.medium:
        return 36;
      case ButtonSize.large:
        return 46;
    }
  }

  double _getFontSize() {
    switch (size) {
      case ButtonSize.small:
        return 12;
      case ButtonSize.medium:
        return 14;
      case ButtonSize.large:
        return 16;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _getHeight(),
      width: !autoResize ? double.infinity : null,
      child: ElevatedButton(
        onPressed:
            state == ButtonState.enable && state != ButtonState.loading
                ? onPressed
                : null,
        style: ElevatedButton.styleFrom(
          elevation: elevation,
          textStyle: context.textStyles.textStyle16.copyWith(
            fontSize: _getFontSize(),
            color: foregroundColor ?? Colors.white,
            fontWeight: FontWeight.w600,
          ),
          alignment: Alignment.center,
          backgroundColor: backgroundColor ?? AppColors.bluePrimary,
          foregroundColor: foregroundColor ?? Colors.white,
          disabledBackgroundColor: backgroundColor ?? AppColors.bluePrimary,
          disabledForegroundColor: foregroundColor ?? Colors.white,
          padding: padding,
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius ?? BorderRadius.circular(8),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ...(state == ButtonState.loading).when(
              () => [
                SizedBox(
                  height: _getFontSize(),
                  width: _getFontSize(),
                  child: CircularProgressIndicator(
                    strokeWidth: size == ButtonSize.large ? 2 : 1,
                    color: foregroundColor ?? Colors.white,
                  ),
                ),
                SizedBox(width: 16),
                Text(text, textAlign: TextAlign.center),
              ],
              () => [Text(text, textAlign: TextAlign.center)],
            ),
          ],
        ),
      ),
    );
  }
}

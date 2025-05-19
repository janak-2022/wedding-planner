import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

enum ButtonType { elevated, outline }

enum ButtonState { enable, disable, loading }

class ButtonWidget extends StatelessWidget {
  factory ButtonWidget.elevated({
    Key? key,
    required String text,
    VoidCallback? onPressed,
    ButtonState state = ButtonState.enable,
    bool autoResize = true,
  }) => ButtonWidget(
    key: key,
    text: text,
    onPressed: onPressed,
    state: state,
    autoResize: autoResize,
    type: ButtonType.elevated,
  );

  factory ButtonWidget.outline({
    Key? key,
    required String text,
    VoidCallback? onPressed,
    ButtonState state = ButtonState.enable,
    bool autoResize = true,
  }) => ButtonWidget(
    key: key,
    text: text,
    onPressed: onPressed,
    state: state,
    autoResize: autoResize,
    type: ButtonType.outline,
  );

  const ButtonWidget({
    super.key,
    required this.text,
    required this.onPressed,
    this.state = ButtonState.enable,
    this.autoResize = true,
    this.type = ButtonType.elevated,
  });

  final String text;
  final VoidCallback? onPressed;
  final ButtonState state;
  final bool autoResize;
  final ButtonType type;

  @override
  Widget build(BuildContext context) {
    final onPressedButton =
        state == ButtonState.enable && state != ButtonState.loading
            ? onPressed
            : null;

    final child = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ...(state == ButtonState.loading).when(
          () => [
            LoadingWidget(size: ProgressSize.medium),
            SizedBox(width: 16),
            Text(text, textAlign: TextAlign.center),
          ],
          () => [Text(text, textAlign: TextAlign.center)],
        ),
      ],
    );

    return SizedBox(
      width: !autoResize ? double.infinity : null,
      child:
          type == ButtonType.elevated
              ? ElevatedButton(onPressed: onPressedButton, child: child)
              : OutlinedButton(onPressed: onPressedButton, child: child),
    );
  }
}

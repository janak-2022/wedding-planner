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
    Widget? prefixIcon,
  }) => ButtonWidget(
    key: key,
    text: text,
    onPressed: onPressed,
    state: state,
    autoResize: autoResize,
    type: ButtonType.elevated,
    prefixIcon: prefixIcon,
  );

  factory ButtonWidget.outline({
    Key? key,
    required String text,
    VoidCallback? onPressed,
    ButtonState state = ButtonState.enable,
    bool autoResize = true,
    Widget? prefixIcon,
  }) => ButtonWidget(
    key: key,
    text: text,
    onPressed: onPressed,
    state: state,
    autoResize: autoResize,
    type: ButtonType.outline,
    prefixIcon: prefixIcon,
  );

  const ButtonWidget({
    super.key,
    required this.text,
    required this.onPressed,
    this.state = ButtonState.enable,
    this.autoResize = true,
    this.type = ButtonType.elevated,
    this.prefixIcon,
  });

  final String text;
  final VoidCallback? onPressed;
  final ButtonState state;
  final bool autoResize;
  final ButtonType type;
  final Widget? prefixIcon;

  @override
  Widget build(BuildContext context) {
    final onPressedButton = state == ButtonState.enable ? onPressed : null;

    return SizedBox(
      width: autoResize ? null : double.infinity,
      height: 50,
      child:
          type == ButtonType.elevated
              ? ElevatedButton(
                onPressed: onPressedButton,
                child: _ButtonContentWidget(
                  text: text,
                  state: state,
                  prefixIcon: prefixIcon,
                ),
              )
              : OutlinedButton(
                onPressed: onPressedButton,
                child: _ButtonContentWidget(
                  text: text,
                  state: state,
                  prefixIcon: prefixIcon,
                ),
              ),
    );
  }
}

class _ButtonContentWidget extends StatelessWidget {
  const _ButtonContentWidget({
    required this.text,
    required this.state,
    this.prefixIcon,
  });

  final String text;
  final Widget? prefixIcon;
  final ButtonState state;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _ButtonLoadingWidget(state: state),
        ...(prefixIcon != null).when(
          () => [
            SizedBox(height: 26, width: 26, child: prefixIcon!),
            const SizedBox(width: 16),
          ],
          () => [],
        ),
        _ButtonNameWidget(text: text),
      ],
    );
  }
}

class _ButtonLoadingWidget extends StatelessWidget {
  const _ButtonLoadingWidget({required this.state});

  final ButtonState state;

  @override
  Widget build(BuildContext context) {
    return (state == ButtonState.loading).when(
      () => Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      () => SizedBox.shrink(),
    );
  }
}

class _ButtonNameWidget extends StatelessWidget {
  const _ButtonNameWidget({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: const TextStyle(color: Colors.white, fontSize: 16),
    );
  }
}

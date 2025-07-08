import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/core/index.dart';

class InputTextWidget extends StatefulWidget {
  const InputTextWidget({
    required this.controller,
    required this.hintText,
    super.key,
    this.enabled = true,
    this.isPassword = false,
    this.maxLines = 1,
    this.keyboardType,
    this.textInputAction,
    this.onSubmitted,
    this.onChanged,
    this.validator,
    this.autoValidateMode,
    this.textCapitalization = TextCapitalization.none,
    this.prefixIcon,
    this.suffixIcon,
    this.onTap,
    this.maxLength = 48,
    this.autoFocus = false,
    this.textAlign = TextAlign.start,
    this.inputFormatters,
  });

  final TextEditingController controller;
  final String hintText;
  final bool enabled;
  final bool isPassword;
  final int maxLines;
  final AutovalidateMode? autoValidateMode;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;
  final ValueChanged<String>? onChanged;
  final TextCapitalization textCapitalization;
  final FormFieldValidator<String>? validator;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Function? onTap;
  final int maxLength;
  final TextAlign textAlign;
  final bool autoFocus;
  final List<TextInputFormatter>? inputFormatters;

  @override
  _InputTextWidgetState createState() => _InputTextWidgetState();
}

class _InputTextWidgetState extends State<InputTextWidget> {
  bool _obscureText = true;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: widget.isPassword ? _obscureText : false,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      autovalidateMode: widget.autoValidateMode,
      onFieldSubmitted: widget.onSubmitted,
      onChanged: widget.onChanged,
      enabled: widget.enabled,
      maxLength: widget.maxLength,
      onTap: () => widget.onTap?.call(),
      autofocus: widget.autoFocus,
      textAlign: widget.textAlign,
      readOnly: widget.onTap != null,
      maxLines: widget.maxLines,
      textCapitalization: widget.textCapitalization,
      validator: widget.validator,
      cursorHeight: 16,
      style: context.textStyles.textStyle16.copyWith(
        fontWeight: FontWeight.w500,
      ),
      onTapOutside: (event) => FocusManager.instance.primaryFocus?.unfocus(),
      inputFormatters: widget.inputFormatters,
      enableInteractiveSelection: widget.onTap == null,
      decoration: InputDecoration(
        counterText: '',
        hintText: widget.hintText,
        prefixIcon: widget.prefixIcon != null
            ? Padding(
                padding: const EdgeInsets.only(left: 8, right: 0),
                child: widget.prefixIcon,
              )
            : null,
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: SvgPicture.asset(
                  _obscureText ? AppIcons.icPassword : AppIcons.icPasswordVisible,
                ),
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
              )
            : widget.suffixIcon ?? null,
      ),
    );
  }
}

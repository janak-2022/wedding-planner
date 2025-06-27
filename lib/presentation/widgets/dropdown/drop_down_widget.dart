import 'dart:math' as math;

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class CustomFormDropdownButton2<T> extends StatefulWidget {
  const CustomFormDropdownButton2({
    super.key,
    required this.hint,
    required this.value,
    required this.dropdownItems,
    required this.onChanged,
    required this.itemBuilder,
    this.hintIcon,
    this.selectedItemBuilder,
    this.buttonPadding,
    this.itemHeight,
    this.validator,
    this.bottomWidget,
  });

  final String hint;
  final Widget? hintIcon;
  final T? value;
  final List<T> dropdownItems;
  final ValueChanged<T?>? onChanged;
  final Widget Function(T, int)? selectedItemBuilder;
  final Widget Function(T, int) itemBuilder;
  final EdgeInsetsGeometry? buttonPadding;
  final double? itemHeight;
  final Widget? bottomWidget;
  final FormFieldValidator<T>? validator;

  @override
  State<CustomFormDropdownButton2<T>> createState() =>
      _CustomFormDropdownButton2State<T>();
}

class _CustomFormDropdownButton2State<T>
    extends State<CustomFormDropdownButton2<T>> {
  @override
  Widget build(BuildContext context) {
    final items = List.generate(widget.dropdownItems.length, (index) {
      return DropdownMenuItem<T>(
        value: widget.dropdownItems[index],
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          margin: EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: widget.dropdownItems[index] == widget.value
                ? AppColors.bluePrimary.withAlpha(25)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: widget.itemBuilder(widget.dropdownItems[index], index),
        ),
      );
    });

    if (widget.bottomWidget != null) {
      items.add(
        DropdownMenuItem<T>(
          enabled: false,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: widget.bottomWidget!,
          ),
        ),
      );
    }

    return DropdownButtonHideUnderline(
      key: ValueKey(widget.dropdownItems),
      child: DropdownButtonFormField2<T>(
        autovalidateMode: AutovalidateMode.onUserInteraction,
        isExpanded: true,
        hint: Row(
          children: [
            ...widget.hintIcon != null
                ? [
                    widget.hintIcon ?? const SizedBox.shrink(),
                    const SizedBox(width: 10),
                  ]
                : [],
            Text(
              widget.hint,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w500,
                color: AppColors.cTextLight,
                height: 1,
              ),
            ),
          ],
        ),
        value: widget.value,
        items: items,
        validator: widget.validator,
        onChanged: (T? newValue) => widget.onChanged?.call(newValue),
        selectedItemBuilder: (context) {
          return List.generate(widget.dropdownItems.length, (index) {
            if (widget.selectedItemBuilder != null) {
              return widget.selectedItemBuilder!(
                widget.dropdownItems[index],
                index,
              );
            }

            return DropdownMenuItem<T>(
              value: widget.dropdownItems[index],
              child: widget.itemBuilder(widget.dropdownItems[index], index),
            );
          });
        },
        iconStyleData: IconStyleData(
          icon: Transform.rotate(
            angle: -math.pi / 2,
            child: Icon(Icons.arrow_back_ios_new_rounded),
          ),
          iconSize: 18,
          iconEnabledColor: AppColors.cInputIcon,
          iconDisabledColor: AppColors.cInputIcon,
        ),
        dropdownStyleData: DropdownStyleData(
          elevation: 8,
          maxHeight: 300,
          width: MediaQuery.of(context).size.width - 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        menuItemStyleData: MenuItemStyleData(
          height: widget.itemHeight ?? kMinInteractiveDimension,
          padding: const EdgeInsets.only(left: 0, right: 0),
        ),
      ),
    );
  }
}

class CustomDropdownButton2<T> extends StatefulWidget {
  const CustomDropdownButton2({
    super.key,
    required this.hint,
    required this.value,
    required this.dropdownItems,
    required this.onChanged,
    required this.itemBuilder,
    this.hintIcon,
    this.selectedItemBuilder,
    this.buttonPadding,
    this.itemHeight,
    this.bottomWidget,
    this.customButton,
  });

  final String hint;
  final Widget? hintIcon;
  final T? value;
  final List<T> dropdownItems;
  final ValueChanged<T?>? onChanged;
  final Widget Function(T, int)? selectedItemBuilder;
  final Widget Function(T, int) itemBuilder;
  final EdgeInsetsGeometry? buttonPadding;
  final double? itemHeight;
  final Widget? bottomWidget;
  final Widget? customButton;

  @override
  State<CustomDropdownButton2<T>> createState() =>
      _CustomDropdownButton2State<T>();
}

class _CustomDropdownButton2State<T> extends State<CustomDropdownButton2<T>> {
  @override
  Widget build(BuildContext context) {
    final items = List.generate(widget.dropdownItems.length, (index) {
      return DropdownMenuItem<T>(
        value: widget.dropdownItems[index],
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          margin: EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: widget.dropdownItems[index] == widget.value
                ? AppColors.bluePrimary.withAlpha(25)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: widget.itemBuilder(widget.dropdownItems[index], index),
        ),
      );
    });

    if (widget.bottomWidget != null) {
      items.add(
        DropdownMenuItem<T>(
          enabled: false,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: widget.bottomWidget!,
          ),
        ),
      );
    }

    return DropdownButtonHideUnderline(
      key: ValueKey(widget.dropdownItems),
      child: DropdownButton2<T>(
        customButton: widget.customButton,
        isExpanded: true,
        hint: Row(
          children: [
            ...widget.hintIcon != null
                ? [
                    widget.hintIcon ?? const SizedBox.shrink(),
                    const SizedBox(width: 10),
                  ]
                : [],
            Text(
              widget.hint,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w500,
                color: AppColors.cTextLight,
                height: 1,
              ),
            ),
          ],
        ),
        value: widget.value,
        items: items,
        onChanged: (T? newValue) => widget.onChanged?.call(newValue),
        selectedItemBuilder: (context) {
          return List.generate(widget.dropdownItems.length, (index) {
            if (widget.selectedItemBuilder != null) {
              return widget.selectedItemBuilder!(
                widget.dropdownItems[index],
                index,
              );
            }

            return DropdownMenuItem<T>(
              value: widget.dropdownItems[index],
              child: widget.itemBuilder(widget.dropdownItems[index], index),
            );
          });
        },
        iconStyleData: IconStyleData(
          icon: Transform.rotate(
            angle: -math.pi / 2,
            child: Icon(Icons.arrow_back_ios_new_rounded),
          ),
          iconSize: 18,
          iconEnabledColor: AppColors.cInputIcon,
          iconDisabledColor: AppColors.cInputIcon,
        ),
        dropdownStyleData: DropdownStyleData(
          elevation: 8,
          maxHeight: 300,
          width: MediaQuery.of(context).size.width - 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        buttonStyleData: ButtonStyleData(
          overlayColor: MaterialStateProperty.all(Colors.transparent),
        ),
        menuItemStyleData: MenuItemStyleData(
          height: widget.itemHeight ?? kMinInteractiveDimension,
          padding: const EdgeInsets.only(left: 0, right: 0),
        ),
      ),
    );
  }
}

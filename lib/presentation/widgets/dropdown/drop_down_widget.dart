import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class DropDownWidget<T> extends StatelessWidget {
  const DropDownWidget({
    super.key,
    required this.items,
    required this.buildItem,
    required this.hintText,
    this.value,
    this.validator,
    this.onChanged,
  });

  final List<T> items;
  final T? value;
  final String hintText;
  final ValueChanged<T?>? onChanged;
  final Widget Function(T value) buildItem;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    return FormField(
      builder: (state) {
        return InputDecorator(
          decoration: InputDecoration().applyDefaults(
            Theme.of(context).inputDecorationTheme,
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<T>(
              value: value,
              hint: Text(
                hintText,
                style: context.textStyles.textStyle16.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.cTextLight,
                ),
              ),
              icon: Transform.rotate(
                angle: -math.pi / 2,
                child: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: AppColors.cTextLight,
                ),
              ),
              items: List.generate(items.length, (index) {
                return DropdownMenuItem<T>(
                  value: items[index],
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: buildItem(items[index]),
                  ),
                );
              }),
              isExpanded: true,
              isDense: true,
              onChanged: onChanged,
            ),
          ),
        );
      },
      validator: validator,
    );
  }
}

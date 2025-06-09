import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class CheckboxWidget extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final double size;

  const CheckboxWidget({
    super.key,
    required this.value,
    required this.onChanged,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: ThemeIconWidget(
        icon: value ? AppIcons.icCheckboxSelected : AppIcons.icCheckboxNormal,
        size: size,
      ),
    );
  }
}

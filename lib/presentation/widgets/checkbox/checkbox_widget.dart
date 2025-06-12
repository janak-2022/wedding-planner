import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class CheckboxWidget extends StatelessWidget {
  const CheckboxWidget({
    super.key,
    required this.value,
    required this.onChanged,
    this.size = 24,
    this.enabled = true,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final double size;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => enabled ? onChanged(!value) : null,
      child: ThemeIconWidget(
        icon: value ? AppIcons.icCheckboxSelected : AppIcons.icCheckboxNormal,
        size: size,
      ),
    );
  }
}

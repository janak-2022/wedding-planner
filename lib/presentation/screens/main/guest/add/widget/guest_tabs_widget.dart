import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestTabsWidget extends StatelessWidget {
  const GuestTabsWidget({
    super.key,
    this.selected,
    required this.tabs,
    this.onTabSelected,
  });

  final String? selected;
  final List<String> tabs;
  final void Function(String, int)? onTabSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.cDivider),
      ),
      child: Row(
        children: List.generate(tabs.length * 2 - 1, (i) {
          if (i.isOdd) {
            return SizedBox(height: 28, child: VerticalDivider());
          }
          final index = i ~/ 2;

          return Expanded(
            child: InkWell(
              splashColor: Colors.transparent,
              onTap: () => onTabSelected?.call(tabs[index], index),
              child: _TabWidget(
                title: tabs[index],
                checked: selected == tabs[index],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _TabWidget extends StatelessWidget {
  const _TabWidget({required this.title, required this.checked});

  final String title;
  final bool checked;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: checked ? AppColors.bluePrimarySwatch.shade100 : Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      alignment: Alignment.center,
      child: Text(
        title,
        style: context.textStyles.textStyle14.copyWith(
          color: checked ? AppColors.cTextBlue : AppColors.cTextDark,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

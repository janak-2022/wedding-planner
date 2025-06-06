import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class CheckListTabsWidget extends StatelessWidget {
  const CheckListTabsWidget({
    super.key,
    this.selected,
    required this.tabs,
    this.onTabSelected,
    this.validator,
  });

  final String? selected;
  final List<String> tabs;
  final FormFieldValidator<String>? validator;
  final void Function(String, int)? onTabSelected;

  @override
  Widget build(BuildContext context) {
    return FormField(
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: validator,
      initialValue: selected,
      builder: (field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: field.hasError
                      ? Theme.of(context).colorScheme.error
                      : AppColors.cDivider,
                ),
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
                      onTap: () {
                        field.didChange(tabs[index]);
                        onTabSelected?.call(tabs[index], index);
                      },
                      child: _TabWidget(
                        title: tabs[index],
                        checked: selected == tabs[index],
                      ),
                    ),
                  );
                }),
              ),
            ),
            if (field.hasError)
              Padding(
                padding: const EdgeInsets.only(left: 14, top: 3),
                child: Text(
                  field.errorText!,
                  style: context.textStyles.textStyle12.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
              ),
          ],
        );
      },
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
        color: checked ? AppColors.greenPrimarySwatch.shade100 : Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      alignment: Alignment.center,
      child: Text(
        title,
        style: context.textStyles.textStyle14.copyWith(
          color: checked
              ? Theme.of(context).primaryColorDark
              : AppColors.cTextDark,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

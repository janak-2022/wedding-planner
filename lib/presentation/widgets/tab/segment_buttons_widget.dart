import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class SegmentData {
  final String title;
  final String? icon;

  SegmentData({required this.title, this.icon});
}

class SegmentButtonsWidget extends StatelessWidget {
  const SegmentButtonsWidget({
    super.key,
    this.selected,
    required this.segments,
    this.onTabSelected,
    this.validator,
  });

  final SegmentData? selected;
  final List<SegmentData> segments;
  final FormFieldValidator<String>? validator;
  final void Function(SegmentData, int)? onTabSelected;

  @override
  Widget build(BuildContext context) {
    return FormField<SegmentData>(
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: (value) => validator?.call(value?.title),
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
                children: List.generate(segments.length * 2 - 1, (i) {
                  if (i.isOdd) {
                    return SizedBox(height: 28, child: VerticalDivider());
                  }
                  final index = i ~/ 2;

                  return Expanded(
                    child: InkWell(
                      splashColor: Colors.transparent,
                      onTap: () {
                        field.didChange(segments[index]);
                        onTabSelected?.call(segments[index], index);
                      },
                      child: _SegmentButtonWidget(
                        item: segments[index],
                        checked: selected == segments[index],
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

class _SegmentButtonWidget extends StatelessWidget {
  const _SegmentButtonWidget({required this.item, required this.checked});

  final SegmentData item;
  final bool checked;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: checked
            ? Theme.of(context).primaryColor.withAlpha(50)
            : Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      alignment: Alignment.center,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ...item.icon != null
              ? [
                  SvgPicture.asset(item.icon!, width: 20, height: 20),
                  const SizedBox(width: 6),
                ]
              : [],
          Flexible(
            child: AutoSizeText(
              item.title,
              style: context.textStyles.textStyle14.copyWith(
                color: checked
                    ? Theme.of(context).primaryColorDark
                    : AppColors.cTextDark,
                fontWeight: FontWeight.w500,
              ),
              minFontSize: 12,
              maxFontSize: 14,
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}

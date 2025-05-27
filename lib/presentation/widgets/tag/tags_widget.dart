import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class TagsWidget extends StatelessWidget {
  const TagsWidget({super.key, required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              context.strings.tags,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(width: 4),
            Icon(
              Icons.info_outline,
              size: 16,
              color: Theme.of(context).primaryColorDark,
            ),
          ],
        ),
        SizedBox(height: 6),
        Wrap(
          spacing: 10,
          children: List.generate(items.length, (index) {
            final tag = items[index];
            return _TagChip(label: tag, onRemove: () {});
          })..add(_AddTagButton()),
        ),
      ],
    );
  }
}

class _TagChip extends StatelessWidget {
  final String label;
  final VoidCallback? onRemove;

  const _TagChip({required this.label, this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: Theme.of(context).primaryColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(width: 8),
          Text(
            label,
            style: context.textStyles.textStyle14.copyWith(
              fontWeight: FontWeight.w600,
              color: Theme.of(context).primaryColorDark,
            ),
          ),
          IconButton(
            icon: Icon(Icons.cancel),
            style: IconButton.styleFrom(
              iconSize: 20,
              backgroundColor: Colors.transparent,
              foregroundColor: Theme.of(context).primaryColorDark,
              padding: EdgeInsets.symmetric(vertical: 4, horizontal: 6),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

class _AddTagButton extends StatelessWidget {
  const _AddTagButton();

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      options: RoundedRectDottedBorderOptions(
        radius: Radius.circular(26),
        padding: EdgeInsets.zero,
        strokeWidth: 1.5,
        color: Theme.of(context).primaryColor,
        dashPattern: [6, 3],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(width: 8),
          Text(
            context.strings.addTag,
            style: context.textStyles.textStyle14.copyWith(
              fontWeight: FontWeight.w600,
              color: Theme.of(context).primaryColorDark,
            ),
          ),
          IconButton(
            icon: Icon(Icons.add_circle),
            style: IconButton.styleFrom(
              iconSize: 20,
              backgroundColor: Colors.transparent,
              foregroundColor: Theme.of(context).primaryColorDark,
              padding: EdgeInsets.symmetric(vertical: 4, horizontal: 6),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

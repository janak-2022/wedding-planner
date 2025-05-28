import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class TagsWidget extends StatelessWidget {
  const TagsWidget({super.key, this.borderColor, this.foregroundColor});

  final Color? borderColor;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return ValueListenableBuilder(
      valueListenable: context.read<DropDownCubit>().tags,
      builder: (context, item, _) {
        return ValueListenableBuilder(
          valueListenable: cubit.tags,
          builder: (context, snapshot, _) {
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
                      size: 18,
                      color: borderColor ?? Theme.of(context).primaryColor,
                    ),
                  ],
                ),
                SizedBox(height: 6),
                Wrap(
                  spacing: 10,
                  children:
                      List.generate(item.length, (index) {
                        final tag = item[index];
                        return _TagChip(
                          label: tag.name,
                          borderColor: borderColor,
                          foregroundColor: foregroundColor,
                          onRemove: () {},
                        );
                      })..add(
                        _AddTagButton(
                          borderColor: borderColor,
                          foregroundColor: foregroundColor,
                        ),
                      ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _TagChip extends StatelessWidget {
  const _TagChip({
    required this.label,
    this.onRemove,
    this.borderColor,
    this.foregroundColor,
  });

  final String label;
  final VoidCallback? onRemove;
  final Color? borderColor;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: borderColor ?? Theme.of(context).primaryColor,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(width: 8),
          Text(
            label,
            style: context.textStyles.textStyle14.copyWith(
              fontWeight: FontWeight.w600,
              color: foregroundColor ?? Theme.of(context).primaryColor,
            ),
          ),
          IconButton(
            icon: Icon(Icons.cancel),
            style: IconButton.styleFrom(
              iconSize: 20,
              backgroundColor: Colors.transparent,
              foregroundColor:
                  foregroundColor ?? Theme.of(context).primaryColor,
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
  const _AddTagButton({this.borderColor, this.foregroundColor});

  final Color? borderColor;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      options: RoundedRectDottedBorderOptions(
        radius: Radius.circular(26),
        padding: EdgeInsets.zero,
        strokeWidth: 1.5,
        color: borderColor ?? Theme.of(context).primaryColor,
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
              color: foregroundColor ?? Theme.of(context).primaryColorDark,
            ),
          ),
          IconButton(
            icon: Icon(Icons.add_circle),
            style: IconButton.styleFrom(
              iconSize: 20,
              backgroundColor: Colors.transparent,
              foregroundColor:
                  foregroundColor ?? Theme.of(context).primaryColorDark,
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

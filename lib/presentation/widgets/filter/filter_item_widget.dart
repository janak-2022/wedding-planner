import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class FilterItemWidget extends StatelessWidget {
  const FilterItemWidget({
    required this.text,
    this.space = 10,
    required this.onRemove,
  });

  final String text;
  final double space;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withAlpha(40),
        borderRadius: BorderRadius.circular(26),
      ),
      margin: EdgeInsets.only(right: space),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(width: 10),
          Text(
            text,
            style: context.textStyles.textStyle14.copyWith(
              fontWeight: FontWeight.w600,
              color: Theme.of(context).primaryColor,
              height: 0.5,
            ),
          ),
          IconButton(
            icon: Icon(Icons.cancel),
            style: IconButton.styleFrom(
              iconSize: 20,
              backgroundColor: Colors.transparent,
              foregroundColor: Theme.of(context).primaryColor,
              padding: EdgeInsets.symmetric(vertical: 4, horizontal: 6),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: onRemove,
          ),
        ],
      ),
    );
  }
}

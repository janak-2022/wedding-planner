import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class MoveDeleteContainerWidget extends StatelessWidget {
  final void Function(String action) onActionSelected;

  const MoveDeleteContainerWidget({super.key, required this.onActionSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            offset: const Offset(0, 1),
            blurRadius: 5,
            spreadRadius: 0,
          ),
        ],
      ),
      padding: EdgeInsets.fromLTRB(10, 6, 10, 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton(
            child: Text(context.strings.moveToButton),
            style: TextButton.styleFrom(
              textStyle: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
              ),
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              tapTargetSize: MaterialTapTargetSize.padded,
            ),
            onPressed: () => onActionSelected(context.strings.moveToButton),
          ),
          TextButton(
            child: Text(context.strings.delete),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.cRed,
              textStyle: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
              ),
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              tapTargetSize: MaterialTapTargetSize.padded,
            ),
            onPressed: () => onActionSelected(context.strings.delete),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class ResentSearchWidget extends StatelessWidget {
  const ResentSearchWidget({required this.items, required this.onSearch});

  final List<String> items;
  final ValueChanged<String> onSearch;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.strings.recentSearch,
          style: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: items.map((e) {
            return TextButton.icon(
              label: Text(e),
              iconAlignment: IconAlignment.end,
              icon: InfoIconWidget(size: 16, onTap: () => onSearch.call(e)),
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).primaryColorDark,
                backgroundColor: Theme.of(context).primaryColor.withAlpha(40),
                textStyle: context.textStyles.textStyle14.copyWith(
                  fontWeight: FontWeight.w500,
                ),
                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 10),
              ),
              onPressed: () {
                showInvitationInformationDialog(
                  context,
                  message: context.strings.invitationDetails,
                );
              },
            );
          }).toList(),
        ),
      ],
    );
  }
}

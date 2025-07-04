import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class EventDetailsWidget extends StatelessWidget {
  const EventDetailsWidget({
    super.key,
    required this.title,
    required this.date,
    required this.description,
    required this.onEditEvent,
  });

  final String title;
  final String date;
  final String description;
  final VoidCallback onEditEvent;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.textStyles.textStyle16.copyWith(
                      fontWeight: FontWeight.w600,
                      height: 1,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ContainerWidget(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    borderRadius: BorderRadius.circular(20),
                    background: Theme.of(context).primaryColor.withValues(alpha: 0.2),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset(AppIcons.icCalenderFilled),
                        const SizedBox(width: 6),
                        Text(
                          date,
                          style: context.textStyles.textStyle12.copyWith(color: AppColors.cTextLight),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: onEditEvent,
              child: Text(context.strings.editEvent),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: AppColors.greenPrimary,
                minimumSize: const Size(0, 0),
                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                textStyle: context.textStyles.textStyle12.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          description.isNotEmpty ? description : '-',
          style: context.textStyles.textStyle12.copyWith(color: AppColors.cTextLight),
        ),
      ],
    );
  }
}

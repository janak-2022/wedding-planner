import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class EventHeaderWidget extends StatelessWidget {
  const EventHeaderWidget({
    super.key,
    required this.title,
    required this.date,
    required this.description,
  });

  final String title;
  final String date;
  final String description;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EventDetailsCubit>();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                title,
                style: context.textStyles.textStyle16.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ),
            InkWell(
              onTap: () => cubit.openEditEventDialog(context),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Theme
                      .of(context)
                      .primaryColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  context.strings.editEvent,
                  style: context.textStyles.textStyle12.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(AppIcons.icCalenderFilled),
              const SizedBox(width: 8),
              Text(
                date,
                style: context.textStyles.textStyle12.copyWith(
                  color: AppColors.cTextLight,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          description,
          style: context.textStyles.textStyle12.copyWith(
            color: AppColors.cTextLight,
          ),
        ),
      ],
    );
  }
}

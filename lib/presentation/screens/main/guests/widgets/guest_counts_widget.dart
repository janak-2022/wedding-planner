import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:primer_progress_bar/primer_progress_bar.dart';

class GuestCounterWidget extends StatelessWidget {
  const GuestCounterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      child: ContainerWidget(
        child: Column(
          children: [
            Text(
              '${context.strings.totalGuests}: 33',
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            PrimerProgressBar(
              showLegend: false,
              maxTotalValue: 33,
              barStyle: SegmentedBarStyle(gap: 0.1, padding: EdgeInsets.zero),
              segments: [
                Segment(value: 8, color: Color(0XFF9CB7DF)),
                Segment(value: 8, color: Color(0XFFBACDE8)),
                Segment(value: 9, color: Color(0XFFCAD7EC)),
                Segment(value: 8, color: Color(0XFFE8EDF5)),
              ],
            ),
            const SizedBox(height: 10),
            const GuestStatusCountWidget(),
          ],
        ),
      ),
    );
  }
}

class GuestStatusCountWidget extends StatelessWidget {
  const GuestStatusCountWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        StatusTextWidget(text: '${context.strings.attending} 8'),
        StatusTextWidget(text: '${context.strings.declined} 8'),
        StatusTextWidget(text: '${context.strings.invited} 9'),
        StatusTextWidget(text: '${context.strings.toInvite} 8'),
      ],
    );
  }
}

class StatusTextWidget extends StatelessWidget {
  final String text;

  const StatusTextWidget({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: context.textStyles.textStyle12.copyWith(
        color: AppColors.cTextLight,
      ),
    );
  }
}

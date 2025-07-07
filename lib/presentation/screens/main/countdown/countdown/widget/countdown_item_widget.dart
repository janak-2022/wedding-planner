import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownItemWidget extends StatelessWidget {
  const CountdownItemWidget({
    super.key,
    required this.cover,
    required this.title,
    required this.date,
    this.onPressed,
  });

  final String cover;
  final String title;
  final DateTime date;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              AppImages.imgIntro1,
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.5),
                  ],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: _CoverDetailsWidget(
              title: title,
              date: date,
              onPressed: onPressed,
            ),
          ),
        ],
      ),
    );
  }
}

class _CoverDetailsWidget extends StatelessWidget {
  const _CoverDetailsWidget({
    required this.title,
    required this.date,
    this.onPressed,
  });

  final String title;
  final DateTime date;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Align(
          alignment: Alignment.topRight,
          child: IconButton(
            onPressed: onPressed,
            icon: SvgPicture.asset(
              AppIcons.icEditCountdown,
              width: 28,
              height: 28,
            ),
            style: IconButton.styleFrom(
              minimumSize: const Size(42, 42),
            ),
          ),
        ),
        const Spacer(),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
          child: Column(
            children: [
              Text(
                title,
                style: context.textStyles.textStyle22.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                date.toddMMyy('.'),
                style: context.textStyles.textStyle14.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 18),
              Container(
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.3),
                  ),
                ),
                child: CountdownTimerWidget(date: date),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

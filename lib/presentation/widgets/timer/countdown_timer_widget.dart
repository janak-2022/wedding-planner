import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownTimerWidget extends StatefulWidget {
  const CountdownTimerWidget({required this.date});

  final DateTime date;

  @override
  State<CountdownTimerWidget> createState() => _CountdownTimerWidgetState();
}

class _CountdownTimerWidgetState extends State<CountdownTimerWidget> {
  late final CountdownTimer countdown;

  @override
  void initState() {
    super.initState();
    final duration = widget.date
        .toUtc()
        .difference(DateTime.now())
        .safeDuration();
    countdown = CountdownTimer(initialSeconds: duration.inSeconds);
    countdown.start();
  }

  @override
  void dispose() {
    countdown.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: countdown.remainingTime,
      builder: (_, snapshot, _) {
        final days = snapshot.inDays;
        final hours = snapshot.inHours % 24;
        final minutes = snapshot.inMinutes % 60;
        final seconds = snapshot.inSeconds % 60;

        String format(int n) => n.toString().padLeft(2, '0');

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _CountdownItemWidget(
              value: format(days),
              label: context.strings.days,
            ),
            _CountdownDividerWidget(),
            _CountdownItemWidget(
              value: format(hours),
              label: context.strings.hours,
            ),
            _CountdownDividerWidget(),
            _CountdownItemWidget(
              value: format(minutes),
              label: context.strings.minutes,
            ),
            _CountdownDividerWidget(),
            _CountdownItemWidget(
              value: format(seconds),
              label: context.strings.seconds,
            ),
          ],
        );
      },
    );
  }
}

class _CountdownItemWidget extends StatelessWidget {
  final String value;
  final String label;

  const _CountdownItemWidget({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: context.textStyles.textStyle32.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w500,
            letterSpacing: 2,
            height: 1,
          ),
        ),
        SizedBox(height: 2),
        Text(
          label,
          style: context.textStyles.textStyle12.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w400,
            letterSpacing: 2,
            height: 1,
          ),
        ),
      ],
    );
  }
}

class _CountdownDividerWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Text(
      ':',
      style: context.textStyles.textStyle20.copyWith(
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

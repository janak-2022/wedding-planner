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
    final duration = widget.date.difference(DateTime.now()).safeDuration();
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
        if (snapshot.years > 0) {
          return CountdownYearsWidget(duration: snapshot);
        } else if (snapshot.months > 0) {
          return CountdownMonthsWidget(duration: snapshot);
        } else {
          return CountdownDaysWidget(duration: snapshot);
        }
      },
    );
  }
}

class CountdownYearsWidget extends StatelessWidget {
  final Duration duration;

  const CountdownYearsWidget({super.key, required this.duration});

  @override
  Widget build(BuildContext context) {
    String format(int n) => n.toString().padLeft(2, '0');

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _CountdownItemWidget(
          value: format(duration.years),
          label: context.strings.years,
        ),
        _CountdownDividerWidget(),
        _CountdownItemWidget(
          value: format(duration.months),
          label: context.strings.months,
        ),
        _CountdownDividerWidget(),
        _CountdownItemWidget(
          value: format(duration.days),
          label: context.strings.days,
        ),
        _CountdownDividerWidget(),
        _CountdownItemWidget(
          value: format(duration.hours),
          label: context.strings.hours,
        ),
      ],
    );
  }
}

class CountdownMonthsWidget extends StatelessWidget {
  final Duration duration;

  const CountdownMonthsWidget({super.key, required this.duration});

  @override
  Widget build(BuildContext context) {
    String format(int n) => n.toString().padLeft(2, '0');

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _CountdownItemWidget(
          value: format(duration.months),
          label: context.strings.months,
        ),
        _CountdownDividerWidget(),
        _CountdownItemWidget(
          value: format(duration.days),
          label: context.strings.days,
        ),
        _CountdownDividerWidget(),
        _CountdownItemWidget(
          value: format(duration.hours),
          label: context.strings.hours,
        ),
        _CountdownDividerWidget(),
        _CountdownItemWidget(
          value: format(duration.minutes),
          label: context.strings.minutes,
        ),
      ],
    );
  }
}

class CountdownDaysWidget extends StatelessWidget {
  final Duration duration;

  const CountdownDaysWidget({super.key, required this.duration});

  @override
  Widget build(BuildContext context) {
    String format(int n) => n.toString().padLeft(2, '0');

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _CountdownItemWidget(
          value: format(duration.days),
          label: context.strings.days,
        ),
        _CountdownDividerWidget(),
        _CountdownItemWidget(
          value: format(duration.hours),
          label: context.strings.hours,
        ),
        _CountdownDividerWidget(),
        _CountdownItemWidget(
          value: format(duration.minutes),
          label: context.strings.minutes,
        ),
        _CountdownDividerWidget(),
        _CountdownItemWidget(
          value: format(duration.seconds),
          label: context.strings.seconds,
        ),
      ],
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

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownScreen extends StatefulWidget {
  const CountdownScreen({super.key});

  @override
  State<CountdownScreen> createState() => _CountdownScreenState();
}

class _CountdownScreenState extends State<CountdownScreen> {
  // Mock data for demonstration
  final String partner1Name = 'James';
  final String partner2Name = 'Marie';
  final DateTime weddingDate = DateTime(2024, 8, 12, 12, 0, 0);
  late Timer _timer;
  Duration _remaining = Duration();

  @override
  void initState() {
    super.initState();
    _updateCountdown();
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => _updateCountdown(),
    );
  }

  void _updateCountdown() {
    final now = DateTime.now();
    setState(() {
      _remaining = weddingDate.difference(now).isNegative
          ? Duration.zero
          : weddingDate.difference(now);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final days = _remaining.inDays;
    final hours = _remaining.inHours % 24;
    final minutes = _remaining.inMinutes % 60;
    final seconds = _remaining.inSeconds % 60;

    return ScaffoldWidget(
      appBar: AppBarWidget(
        title: context.strings.countdown,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Stack(
                children: [
                  ContainerWidget(
                    background: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    padding: EdgeInsets.zero,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Stack(
                        children: [
                          // Wedding image (placeholder)
                          SizedBox(
                            width: double.infinity,
                            height: 640,
                            child: Image.asset(
                              AppImages.imgIntro1,
                              fit: BoxFit.cover,
                            ),
                          ),
                          // Overlay for text and timer
                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.black.withOpacity(0.5),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          // Edit icon
                          Positioned(
                            top: 6,
                            right: 6,
                            child: IconButton(
                              icon: SvgPicture.asset(AppIcons.icEditCountdown),
                              onPressed: () {},
                              // padding: EdgeInsets.zero,
                            ),
                          ),
                          // Names, date, and countdown
                          Positioned.fill(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16.0,
                                  ),
                                  child: Column(
                                    children: [
                                      Text(
                                        '$partner1Name & $partner2Name',
                                        style: context.textStyles.textStyle22
                                            .copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                              shadows: [
                                                Shadow(
                                                  blurRadius: 8,
                                                  color: Colors.black
                                                      .withOpacity(0.5),
                                                  offset: Offset(0, 2),
                                                ),
                                              ],
                                            ),
                                        textAlign: TextAlign.center,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${weddingDate.day}.${weddingDate.month}.${weddingDate.year}',
                                        style: context.textStyles.textStyle14
                                            .copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w400,
                                              shadows: [
                                                Shadow(
                                                  blurRadius: 6,
                                                  color: Colors.black
                                                      .withOpacity(0.4),
                                                  offset: Offset(0, 1),
                                                ),
                                              ],
                                            ),
                                        textAlign: TextAlign.center,
                                      ),
                                      const SizedBox(height: 18),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 12,
                                          horizontal: 16,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.18),
                                          borderRadius: BorderRadius.circular(
                                            14,
                                          ),
                                          border: Border.all(
                                            color: Colors.white.withOpacity(
                                              0.3,
                                            ),
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            _CountdownItem(
                                              value: days.toString().padLeft(
                                                2,
                                                '0',
                                              ),
                                              label: 'Days',
                                            ),
                                            _CountdownDivider(),
                                            _CountdownItem(
                                              value: hours.toString().padLeft(
                                                2,
                                                '0',
                                              ),
                                              label: 'Hours',
                                            ),
                                            _CountdownDivider(),
                                            _CountdownItem(
                                              value: minutes.toString().padLeft(
                                                2,
                                                '0',
                                              ),
                                              label: 'Minutes',
                                            ),
                                            _CountdownDivider(),
                                            _CountdownItem(
                                              value: seconds.toString().padLeft(
                                                2,
                                                '0',
                                              ),
                                              label: 'Seconds',
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 24),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          CreateCountdownRoute().push<void>(context);
        },
        child: const Icon(Icons.add, size: 32),
      ),
    );
  }
}

class _CountdownItem extends StatelessWidget {
  final String value;
  final String label;

  const _CountdownItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: context.textStyles.textStyle36.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w500,
            fontSize: 32,
            height: 1,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: context.textStyles.textStyle12.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w400,
            height: 1,
          ),
        ),
      ],
    );
  }
}

class _CountdownDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6.0),
      child: Text(
        ':',
        style: context.textStyles.textStyle20.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

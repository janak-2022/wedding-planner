import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownScreen extends StatefulWidget {
  const CountdownScreen({super.key});

  @override
  State<CountdownScreen> createState() => _CountdownScreenState();
}

class _CountdownScreenState extends State<CountdownScreen> {
  late CreateCountdownCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = CreateCountdownCubit();
    _cubit.init();
  }

  @override
  void dispose() {
    _cubit.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: BlocBuilder<CreateCountdownCubit, CreateCountdownState>(
        builder: (context, state) {
          return ScaffoldWidget(
            appBar: AppBarWidget(
              title: context.strings.countdown,
            ),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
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
                                    icon: SvgPicture.asset(
                                      AppIcons.icEditCountdown,
                                    ),
                                    onPressed: () => _cubit.onEditCountdown(),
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
                                              '${_cubit.partner1Name} & ${_cubit.partner2Name}',
                                              style: context
                                                  .textStyles
                                                  .textStyle22
                                                  .copyWith(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.bold,
                                                    shadows: [
                                                      Shadow(
                                                        blurRadius: 8,
                                                        color: Colors.black
                                                            .withOpacity(0.5),
                                                        offset: const Offset(
                                                          0,
                                                          2,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                              textAlign: TextAlign.center,
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              '${_cubit.weddingDate.day}.${_cubit.weddingDate.month}.${_cubit.weddingDate.year}',
                                              style: context
                                                  .textStyles
                                                  .textStyle14
                                                  .copyWith(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.w400,
                                                    shadows: [
                                                      Shadow(
                                                        blurRadius: 6,
                                                        color: Colors.black
                                                            .withOpacity(0.4),
                                                        offset: const Offset(
                                                          0,
                                                          1,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                              textAlign: TextAlign.center,
                                            ),
                                            const SizedBox(height: 18),
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    vertical: 12,
                                                    horizontal: 16,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: Colors.white.withOpacity(
                                                  0.18,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(
                                                      14,
                                                    ),
                                                border: Border.all(
                                                  color: Colors.white
                                                      .withOpacity(
                                                        0.3,
                                                      ),
                                                ),
                                              ),
                                              child: ValueListenableBuilder<Duration>(
                                                valueListenable:
                                                    _cubit.remaining,
                                                builder:
                                                    (
                                                      context,
                                                      remaining,
                                                      child,
                                                    ) {
                                                      final days =
                                                          remaining.inDays;
                                                      final hours =
                                                          remaining.inHours %
                                                          24;
                                                      final minutes =
                                                          remaining.inMinutes %
                                                          60;
                                                      final seconds =
                                                          remaining.inSeconds %
                                                          60;

                                                      return Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceEvenly,
                                                        children: [
                                                          _CountdownItem(
                                                            value: days
                                                                .toString()
                                                                .padLeft(
                                                                  2,
                                                                  '0',
                                                                ),
                                                            label: 'Days',
                                                          ),
                                                          _CountdownDivider(),
                                                          _CountdownItem(
                                                            value: hours
                                                                .toString()
                                                                .padLeft(
                                                                  2,
                                                                  '0',
                                                                ),
                                                            label: 'Hours',
                                                          ),
                                                          _CountdownDivider(),
                                                          _CountdownItem(
                                                            value: minutes
                                                                .toString()
                                                                .padLeft(
                                                                  2,
                                                                  '0',
                                                                ),
                                                            label: 'Minutes',
                                                          ),
                                                          _CountdownDivider(),
                                                          _CountdownItem(
                                                            value: seconds
                                                                .toString()
                                                                .padLeft(
                                                                  2,
                                                                  '0',
                                                                ),
                                                            label: 'Seconds',
                                                          ),
                                                        ],
                                                      );
                                                    },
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
              onPressed: () => _cubit.onCreateCountdown(context),
              child: const Icon(Icons.add, size: 32),
            ),
          );
        },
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
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 6.0),
      child: Text(
        ':',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
    );
  }
}

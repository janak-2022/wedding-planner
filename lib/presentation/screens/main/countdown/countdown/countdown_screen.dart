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
  final currentPage = ValueNotifier(0);

  @override
  void initState() {
    super.initState();
    context.read<CountdownCubit>().init(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CountdownCubit>();

    return BlocBuilder<CountdownCubit, CountdownState>(
      builder: (context, state) {
        return ScaffoldWidget(
          appBar: AppBarWidget(
            title: context.strings.countdown,
            actions: state.maybeWhen(
              success: (items, _) => items.isNotEmpty
                  ? [
                      IconButton(
                        onPressed: () {
                          final item = cubit.state.items[currentPage.value];
                          cubit.onCreateCountdown(context, item);
                        },
                        icon: SvgPicture.asset(
                          AppIcons.icEditDropdown,
                          width: 22,
                          height: 22,
                          colorFilter: ColorFilter.mode(
                            AppColors.cTextDark,
                            BlendMode.srcATop,
                          ),
                        ),
                        style: IconButton.styleFrom(
                          minimumSize: const Size(40, 40),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: IconButton(
                          onPressed: () {
                            final key = cubit.state.keys[currentPage.value];
                            Screenshot.instance.takeScreenshotAndShare(
                              context,
                              key,
                            );
                          },
                          icon: Icon(Icons.share_rounded),
                          style: IconButton.styleFrom(
                            foregroundColor: AppColors.cTextDark,
                            minimumSize: const Size(40, 40),
                          ),
                        ),
                      ),
                    ]
                  : [],
              orElse: () => [],
            ),
          ),
          floatingActionButton: Row(
            children: [
              const SizedBox(width: 32),
              state.maybeWhen(
                success: (items, _) {
                  return items.isNotEmpty
                      ? FloatingActionButton(
                          onPressed: () {
                            final item = cubit.state.items[currentPage.value];
                            cubit.onSaveToCalendar(context, item);
                          },
                          child: const Icon(Icons.event_rounded, size: 30),
                        )
                      : SizedBox.shrink();
                },
                orElse: () => SizedBox.shrink(),
              ),

              Spacer(),
              FloatingActionButton(
                onPressed: () => cubit.onCreateCountdown(context, null),
                child: const Icon(Icons.add, size: 32),
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: state.maybeWhen(
              loading: () => Center(child: LoadingWidget()),
              failed: (message) {
                return Center(
                  child: FirstPageErrorWidget(
                    message: context.strings.erCountdownMessage,
                    onRetry: () => cubit.refresh(),
                  ),
                );
              },
              success: (items, keys) {
                Size size = MediaQuery.of(context).size;

                if (items.isEmpty) {
                  return Center(
                    child: NoDataFoundWidget(
                      image: AppImages.imgNoCountdown,
                      title: context.strings.noCountdownTitle,
                      description: context.strings.noCountdownDescription,
                    ),
                  );
                }

                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CarouselSlider.builder(
                      itemCount: items.length,
                      itemBuilder: (context, index, _) {
                        return RepaintBoundary(
                          key: keys[index],
                          child: _CountdownItemWidget(
                            key: ValueKey(items[index].id),
                            item: items[index],
                          ),
                        );
                      },
                      options: CarouselOptions(
                        height: size.height * 0.7,
                        autoPlay: false,
                        viewportFraction: 0.85,
                        enlargeFactor: 0.2,
                        enlargeCenterPage: true,
                        enableInfiniteScroll: false,
                        onPageChanged: (index, reason) =>
                            currentPage.value = index,
                      ),
                    ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.center,
                        child: _CountdownIndicatorWidget(
                          totalPages: items.length,
                          currentPage: currentPage,
                        ),
                      ),
                    ),
                  ],
                );
              },
              orElse: () => SizedBox.shrink(),
            ),
          ),
        );
      },
    );
  }
}

class _CountdownItemWidget extends StatelessWidget {
  const _CountdownItemWidget({super.key, required this.item});

  final Countdown item;

  @override
  Widget build(BuildContext context) {
    return item.layout.when(
      template1: () => CountdownTemplateCoverWidget(
        key: ValueKey(item.id),
        item: item,
        content: CountdownTemplateWidget1(item: item),
      ),
      template2: () => CountdownTemplateCoverWidget(
        key: ValueKey(item.id),
        item: item,
        content: CountdownTemplateWidget2(item: item),
      ),
      template3: () => CountdownTemplateCoverWidget(
        key: ValueKey(item.id),
        item: item,
        content: CountdownTemplateWidget3(item: item),
      ),
      template4: () => CountdownTemplateCoverWidget(
        key: ValueKey(item.id),
        item: item,
        content: CountdownTemplateWidget4(item: item),
      ),
      template5: () => CountdownTemplateCoverWidget(
        key: ValueKey(item.id),
        item: item,
        content: CountdownTemplateWidget5(item: item),
      ),
      template6: () => CountdownTemplateCoverWidget(
        key: ValueKey(item.id),
        item: item,
        content: CountdownTemplateWidget6(item: item),
      ),
      template7: () => CountdownTemplateCoverWidget(
        key: ValueKey(item.id),
        item: item,
        content: CountdownTemplateWidget7(item: item),
      ),
      template8: () => CountdownTemplateCoverWidget(
        key: ValueKey(item.id),
        item: item,
        content: CountdownTemplateWidget8(item: item),
      ),
      template9: () => CountdownTemplateCoverWidget(
        key: ValueKey(item.id),
        item: item,
        content: CountdownTemplateWidget9(item: item),
      ),
      template10: () => CountdownTemplateCoverWidget(
        key: ValueKey(item.id),
        item: item,
        content: CountdownTemplateWidget10(item: item),
      ),
      template11: () => CountdownTemplateCoverWidget(
        key: ValueKey(item.id),
        item: item,
        content: CountdownTemplateWidget11(item: item),
      ),
      template12: () => CountdownTemplateCoverWidget(
        key: ValueKey(item.id),
        item: item,
        content: CountdownTemplateWidget12(item: item),
      ),
      none: () => SizedBox.shrink(),
    );
  }
}

class _CountdownIndicatorWidget extends StatelessWidget {
  const _CountdownIndicatorWidget({
    required this.totalPages,
    required this.currentPage,
  });

  final int totalPages;
  final ValueNotifier<int> currentPage;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: currentPage,
      builder: (context, page, _) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            totalPages,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: page == index ? 10 : 6,
              height: page == index ? 10 : 6,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: page == index
                    ? Theme.of(context).primaryColor
                    : Colors.grey.shade300,
              ),
            ),
          ),
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownScreen extends StatefulWidget {
  const CountdownScreen({super.key});

  @override
  State<CountdownScreen> createState() => _CountdownScreenState();
}

class _CountdownScreenState extends State<CountdownScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CountdownCubit>().init(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CountdownCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.countdown),
      floatingActionButton: FloatingActionButton(
        onPressed: () => cubit.onCreateCountdown(context, null),
        child: const Icon(Icons.add, size: 32),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: BlocBuilder<CountdownCubit, CountdownState>(
          builder: (context, state) {
            return state.maybeWhen(
              loading: () => Center(child: LoadingWidget()),
              failed: (message) {
                return Center(
                  child: FirstPageErrorWidget(
                    onRetry: () => cubit.refresh(),
                  ),
                );
              },
              success: (items) {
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

                return CarouselSlider.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index, _) {
                    return _CountdownItemWidget(
                      key: ValueKey(items[index].id),
                      item: items[index],
                    );
                  },
                  options: CarouselOptions(
                    height: size.height * 0.7,
                    autoPlay: false,
                    viewportFraction: 0.85,
                    enlargeFactor: 0.2,
                    enlargeCenterPage: true,
                    enableInfiniteScroll: false,
                    onPageChanged: (index, reason) {},
                  ),
                );
              },
              orElse: () => SizedBox.shrink(),
            );
          },
        ),
      ),
    );
  }
}

class _CountdownItemWidget extends StatelessWidget {
  const _CountdownItemWidget({super.key, required this.item});

  final Countdown item;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CountdownCubit>();

    return item.layout.when(
      template1: () => CountdownTemplateCoverWidget(
        key: ValueKey(item.id),
        item: item,
        content: CountdownTemplateWidget1(item: item),
        onPressed: () => cubit.onCreateCountdown(context, item),
      ),
      template2: () => CountdownTemplateCoverWidget(
        key: ValueKey(item.id),
        item: item,
        content: CountdownTemplateWidget2(item: item),
        onPressed: () => cubit.onCreateCountdown(context, item),
      ),
      template3: () => CountdownTemplateCoverWidget(
        key: ValueKey(item.id),
        item: item,
        content: CountdownTemplateWidget3(item: item),
        onPressed: () => cubit.onCreateCountdown(context, item),
      ),
      template4: () => CountdownTemplateCoverWidget(
        key: ValueKey(item.id),
        item: item,
        content: CountdownTemplateWidget4(item: item),
        onPressed: () => cubit.onCreateCountdown(context, item),
      ),
      template5: () => CountdownTemplateCoverWidget(
        key: ValueKey(item.id),
        item: item,
        content: CountdownTemplateWidget5(item: item),
        onPressed: () => cubit.onCreateCountdown(context, item),
      ),
      none: () => SizedBox.shrink(),
    );
  }
}

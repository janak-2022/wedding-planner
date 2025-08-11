import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class FaqsScreen extends StatefulWidget {
  const FaqsScreen({super.key});

  @override
  State<FaqsScreen> createState() => _FaqsScreenState();
}

class _FaqsScreenState extends State<FaqsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<FaqsCubit>().init();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FaqsCubit>();

    return ScaffoldWidget(
      backgroundColor: Colors.white,
      appBar: AppBarWidget(title: context.strings.faqs),
      body: BlocBuilder<FaqsCubit, FaqsState>(
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            success: (items, filtered) => filtered.isNotEmpty
                ? SingleChildScrollView(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.strings.howCanWeHelpYou,
                          style: context.textStyles.textStyle28.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _FaqsCategoriesWidget(items: items),
                        const SizedBox(height: 16),
                        _FaqsContentWidget(items: filtered),
                      ],
                    ),
                  )
                : Center(
                    child: NoDataFoundWidget(
                      image: AppImages.imgNoCountdown,
                      title: context.strings.noHomeTitle,
                      description: context.strings.noFaqsDescription,
                    ),
                  ),
            failed: (message) => Center(
              child: FirstPageErrorWidget(
                onRetry: () => cubit.init(),
              ),
            ),
            orElse: () => SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

class _FaqsCategoriesWidget extends StatelessWidget {
  const _FaqsCategoriesWidget({required this.items});

  final List<FaqsCategory> items;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FaqsCubit>();

    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: items.length + 1,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final isViewAll = index == items.length;
          final item = isViewAll ? null : items[index];

          return InkWell(
            splashColor: Colors.transparent,
            borderRadius: const BorderRadius.all(Radius.circular(14)),
            onTap: () => cubit.filter(isViewAll ? items : [item!]),
            child: ContainerWidget(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
              background: AppColors.greenPrimary.withValues(
                alpha: isViewAll ? 0.2 : (item!.selected ? 0.5 : 0.2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  isViewAll
                      ? Icon(
                          Icons.refresh_rounded,
                          color: AppColors.cInputIcon,
                          size: 30,
                        )
                      : Image.network(item!.icon, width: 30, height: 30),
                  Text(
                    isViewAll ? context.strings.viewAll : item!.name,
                    style: context.textStyles.textStyle16.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _FaqsContentWidget extends StatelessWidget {
  const _FaqsContentWidget({required this.items});

  final List<FaqsCategory> items;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final item = items[index];

        return CollapsibleSectionWidget(
          title: item.name,
          icon: Container(
            padding: EdgeInsets.symmetric(vertical: 6, horizontal: 6),
            margin: EdgeInsets.only(right: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Image.network(item.icon, width: 18, height: 18),
          ),
          content: ListView.separated(
            itemCount: item.faqs.length,
            shrinkWrap: true,
            padding: EdgeInsets.only(top: 10),
            physics: NeverScrollableScrollPhysics(),
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              return _FaqsContentListWidget(item: item.faqs[index]);
            },
          ),
        );
      },
    );
  }
}

class _FaqsContentListWidget extends StatefulWidget {
  const _FaqsContentListWidget({required this.item});

  final Faqs item;

  @override
  State<_FaqsContentListWidget> createState() => _FaqsContentListWidgetState();
}

class _FaqsContentListWidgetState extends State<_FaqsContentListWidget> {
  final _expanded = ValueNotifier(false);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _expanded,
      builder: (context, snapshot, _) {
        return InkWell(
          splashColor: Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          onTap: () => _expanded.value = !snapshot,
          child: ContainerWidget(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.item.question,
                        style: context.textStyles.textStyle16.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Transform.rotate(
                      angle: snapshot ? math.pi / 2 : -math.pi / 2,
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: 16,
                        color: AppColors.cInputIcon,
                      ),
                    ),
                  ],
                ),
                ...snapshot
                    ? [
                        SizedBox(height: 8),
                        Text(
                          widget.item.answer,
                          style: context.textStyles.textStyle12.copyWith(
                            color: AppColors.cTextLight,
                          ),
                        ),
                      ]
                    : [],
              ],
            ),
          ),
        );
      },
    );
  }
}

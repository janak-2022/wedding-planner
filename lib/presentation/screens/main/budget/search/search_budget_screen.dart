import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:primer_progress_bar/primer_progress_bar.dart';

class SearchBudgetScreen extends StatefulWidget {
  const SearchBudgetScreen({super.key});

  @override
  State<SearchBudgetScreen> createState() => _SearchBudgetScreenState();
}

class _SearchBudgetScreenState extends State<SearchBudgetScreen> {
  @override
  void initState() {
    super.initState();
    context.read<SearchBudgetCubit>().initRecentSearch();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SearchBudgetCubit>();

    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        titleSpacing: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded),
          style: IconButton.styleFrom(minimumSize: Size(40, 40)),
          onPressed: context.pop,
        ),
        title: Padding(
          padding: const EdgeInsets.only(right: 20),
          child: SearchInputWidget(
            controller: cubit.controller,
            hintText: context.strings.budgetSearchHint,
            onSearch: (value) => cubit.search(text: value),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ValueListenableBuilder(
              valueListenable: cubit.resentSearch,
              builder: (context, snapshot, _) {
                return snapshot.isNotEmpty
                    ? Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: ResentSearchWidget(
                          items: snapshot,
                          onSearch: (value) {
                            cubit.controller.text = value;
                            cubit.search(text: value);
                          },
                        ),
                      )
                    : SizedBox.shrink();
              },
            ),
            _SearchListWidget(),
          ],
        ),
      ),
    );
  }
}

class _SearchListWidget extends StatelessWidget {
  const _SearchListWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SearchBudgetCubit>();

    return Expanded(
      child: PagingListener(
        controller: cubit.pagination,
        builder: (context, state, fetchNextPage) {
          return PagedListView<int, Budget>.separated(
            state: state,
            fetchNextPage: fetchNextPage,
            separatorBuilder: (_, _) => SizedBox(height: 10),
            builderDelegate: PagedChildBuilderDelegate(
              itemBuilder: (context, item, index) {
                return InkWell(
                  splashColor: Colors.transparent,
                  onTap: () => cubit.onBudgetSelect(context, item),
                  child: _SearchItemWidget(item: item),
                );
              },
              noItemsFoundIndicatorBuilder: (_) {
                if (cubit.resentSearch.value.isEmpty) {
                  if (cubit.params.value.search?.trim().isNotEmpty ?? false) {
                    return NoDataFoundWidget(
                      image: AppImages.imgNoEventData,
                      title: context.strings.noResults,
                      description: context.strings.noResultsDescription,
                    );
                  } else {
                    return NoDataFoundWidget(
                      image: AppImages.imgNoEventData,
                      title: context.strings.budgetSearchTitle,
                      description: context.strings.budgetSearchDescription,
                    );
                  }
                }
                return SizedBox.shrink();
              },
            ),
          );
        },
      ),
    );
  }
}

class _SearchItemWidget extends StatelessWidget {
  const _SearchItemWidget({required this.item});

  final Budget item;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).primaryColor;

    return ContainerWidget(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                item.title,
                style: context.textStyles.textStyle14.copyWith(
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
              Spacer(),
              item.status.when(
                paid: () => ColoredLabelWidget(
                  text: context.strings.paid,
                  background: Theme.of(context).primaryColor,
                  foreground: Colors.white,
                ),
                booked: () => ColoredLabelWidget(
                  text: context.strings.planning,
                  background: Theme.of(context).primaryColor.withAlpha(150),
                  foreground: Theme.of(context).primaryColorDark,
                ),
                planning: () => ColoredLabelWidget(
                  text: context.strings.booked,
                  background: Theme.of(context).primaryColor.withAlpha(200),
                  foreground: Theme.of(context).primaryColorDark,
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          PrimerProgressBar(
            showLegend: false,
            maxTotalValue: item.total > 0 ? item.total : 1,
            barStyle: SegmentedBarStyle(
              gap: 0.1,
              size: 8,
              padding: EdgeInsets.zero,
              backgroundColor: color.getColorShade(10),
            ),
            segments: [
              Segment(
                value: item.totalPaid,
                color: color.getColorShade(1, totalShades: 3),
              ),
              Segment(
                value: item.totalPending,
                color: color.getColorShade(2, totalShades: 3),
              ),
              Segment(
                value: item.budgetAllocated,
                color: color.getColorShade(3, totalShades: 3),
              ),
            ],
          ),
          SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${context.strings.totalPaid} ${item.totalPaid}',
                style: context.textStyles.textStyle10.copyWith(
                  color: AppColors.cTextLight,
                ),
              ),
              Text(
                '${context.strings.totalBudget} ${item.budgetAllocated}',
                style: context.textStyles.textStyle10.copyWith(
                  color: AppColors.cTextLight,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

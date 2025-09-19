import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:perfect_wedding_planner/index.dart';

class SearchSupplierScreen extends StatefulWidget {
  const SearchSupplierScreen({super.key});

  @override
  State<SearchSupplierScreen> createState() => _SearchSupplierScreenState();
}

class _SearchSupplierScreenState extends State<SearchSupplierScreen> {
  @override
  void initState() {
    super.initState();
    context.read<SearchSupplierCubit>().initRecentSearch();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SearchSupplierCubit>();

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
            hintText: context.strings.supplierSearchHint,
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
    final cubit = context.read<SearchSupplierCubit>();

    return Expanded(
      child: PagingListener(
        controller: cubit.pagination,
        builder: (context, state, fetchNextPage) {
          return PagedListView<int, Supplier>.separated(
            state: state,
            fetchNextPage: fetchNextPage,
            separatorBuilder: (_, _) => SizedBox(height: 10),
            builderDelegate: PagedChildBuilderDelegate(
              itemBuilder: (context, item, index) {
                return InkWell(
                  splashColor: Colors.transparent,
                  onTap: () => cubit.onSupplierSelect(context, item),
                  child: _SearchItemWidget(item: item),
                );
              },
              noItemsFoundIndicatorBuilder: (_) {
                if (cubit.resentSearch.value.isEmpty) {
                  if (cubit.params.value.search?.trim().isNotEmpty ?? false) {
                    return NoDataFoundWidget(
                      image: AppImages.imgNoSupplierData,
                      title: context.strings.noResults,
                      description: context.strings.noResultsDescription,
                    );
                  } else {
                    return NoDataFoundWidget(
                      image: AppImages.imgNoSupplierData,
                      title: context.strings.supplierSearchTitle,
                      description: context.strings.supplierSearchDescription,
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

  final Supplier item;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                item.fullName,
                style: context.textStyles.textStyle14.copyWith(
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
              Spacer(),
              item.rating != Rating.none
                  ? ContainerWidget(
                      padding: EdgeInsets.fromLTRB(8, 2, 6, 2),
                      background: Theme.of(context).primaryColor.withAlpha(60),
                      child: Row(
                        children: [
                          Text(
                            ratingToJson(item.rating).toString(),
                            style: context.textStyles.textStyle12.copyWith(
                              height: 1,
                              letterSpacing: 1,
                            ),
                          ),
                          SizedBox(width: 2),
                          SvgPicture.asset(
                            AppIcons.icStarFill,
                            colorFilter: ColorFilter.mode(
                              Theme.of(context).primaryColor,
                              BlendMode.srcIn,
                            ),
                            width: 12,
                            height: 12,
                          ),
                        ],
                      ),
                    )
                  : SizedBox.shrink(),
              SizedBox(width: 6),
              item.status?.when(
                    identified: () => ColoredLabelWidget(
                      text: context.strings.identified,
                      background: Theme.of(context).primaryColor.withAlpha(80),
                      foreground: Theme.of(context).primaryColorDark,
                    ),
                    requested: () => ColoredLabelWidget(
                      text: context.strings.requested,
                      background: Theme.of(context).primaryColor.withAlpha(200),
                      foreground: Theme.of(context).primaryColorDark,
                    ),
                    rejected: () => ColoredLabelWidget(
                      text: context.strings.rejected,
                      background: Theme.of(context).primaryColor.withAlpha(120),
                      foreground: Theme.of(context).primaryColorDark,
                    ),
                    booked: () => ColoredLabelWidget(
                      text: context.strings.booked,
                      background: Theme.of(context).primaryColor,
                      foreground: Colors.white,
                    ),
                  ) ??
                  SizedBox.shrink(),
            ],
          ),
          SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                item.category?.name ?? '',
                style: context.textStyles.textStyle14.copyWith(
                  color: AppColors.cTextLight,
                  height: 1,
                ),
              ),
              Spacer(),
              Text(
                '${item.amount ?? '0'}',
                style: context.textStyles.textStyle14.copyWith(
                  color: AppColors.cTextLight,
                  height: 1,
                ),
              ),
              CurrencyIconWidget(size: 14, color: AppColors.cTextLight),
            ],
          ),
        ],
      ),
    );
  }
}

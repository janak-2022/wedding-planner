import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:perfect_wedding_planner/index.dart';

class SearchGuestScreen extends StatefulWidget {
  const SearchGuestScreen({super.key});

  @override
  State<SearchGuestScreen> createState() => _SearchGuestScreenState();
}

class _SearchGuestScreenState extends State<SearchGuestScreen> {
  @override
  void initState() {
    super.initState();
    context.read<GuestSearchCubit>().initRecentSearch();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestSearchCubit>();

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
            hintText: context.strings.guestSearchHint,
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
    final cubit = context.read<GuestSearchCubit>();

    return Expanded(
      child: PagingListener(
        controller: cubit.pagination,
        builder: (context, state, fetchNextPage) {
          return PagedListView<int, Guest>.separated(
            state: state,
            fetchNextPage: fetchNextPage,
            separatorBuilder: (_, _) => SizedBox(height: 10),
            builderDelegate: PagedChildBuilderDelegate(
              itemBuilder: (context, item, index) {
                return InkWell(
                  splashColor: Colors.transparent,
                  onTap: () => cubit.onGuestSelect(context, item),
                  child: _SearchItemWidget(item: item),
                );
              },
              noItemsFoundIndicatorBuilder: (_) {
                if (cubit.resentSearch.value.isEmpty) {
                  if (cubit.params.value.search?.trim().isNotEmpty ?? false) {
                    return NoDataFoundWidget(
                      image: AppImages.imgNoGuestResultData,
                      title: context.strings.noResults,
                      description: context.strings.noResultsDescription,
                    );
                  } else {
                    return NoDataFoundWidget(
                      image: AppImages.imgNoGuestResultData,
                      title: context.strings.guestSearchTitle,
                      description: context.strings.guestSearchDescription,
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

  final Guest item;

  String getMainGuestName(BuildContext context, String name) {
    if (name.isNotEmpty) {
      return '${name.firstName}\'s ${context.strings.companion}';
    }

    return '';
  }

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.fullName,
                style: context.textStyles.textStyle14.copyWith(
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
              ...item.mainGuest != null
                  ? [
                      SizedBox(height: 8),
                      ColoredLabelWidget(
                        text: getMainGuestName(
                          context,
                          item.mainGuest?.fullName ?? '',
                        ),
                        background: AppColors.bluePrimarySwatch.shade200,
                        foreground: Theme.of(context).primaryColorDark,
                      ),
                    ]
                  : [
                      ...item.relationship != null
                          ? [
                              SizedBox(height: 8),
                              Text(
                                item.relationship?.name ?? '',
                                style: context.textStyles.textStyle12.copyWith(
                                  height: 1,
                                ),
                              ),
                            ]
                          : [],
                    ],
            ],
          ),
          ColoredLabelWidget(text: item.status?.localizedValue(context) ?? ''),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:perfect_wedding_planner/index.dart';

class SearchChecklistScreen extends StatefulWidget {
  const SearchChecklistScreen({super.key});

  @override
  State<SearchChecklistScreen> createState() => _SearchChecklistScreenState();
}

class _SearchChecklistScreenState extends State<SearchChecklistScreen> {
  @override
  void initState() {
    super.initState();
    context.read<SearchChecklistCubit>().initRecentSearch();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SearchChecklistCubit>();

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
            hintText: context.strings.checklistSearchHint,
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
    final cubit = context.read<SearchChecklistCubit>();

    return Expanded(
      child: PagingListener(
        controller: cubit.pagination,
        builder: (context, state, fetchNextPage) {
          return PagedListView<int, Checklist>.separated(
            state: state,
            fetchNextPage: fetchNextPage,
            separatorBuilder: (_, _) => SizedBox(height: 10),
            builderDelegate: PagedChildBuilderDelegate(
              itemBuilder: (context, item, index) {
                return InkWell(
                  splashColor: Colors.transparent,
                  onTap: () => cubit.onChecklistSelect(context, item),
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
                      title: context.strings.checklistSearchTitle,
                      description: context.strings.checklistSearchDescription,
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

  final Checklist item;

  @override
  Widget build(BuildContext context) {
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
              item.priority?.when(
                    low: () => SizedBox.shrink(),
                    medium: () => SizedBox.shrink(),
                    high: () {
                      return Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: SvgPicture.asset(
                          AppIcons.icFlag,
                          height: 20,
                          width: 20,
                        ),
                      );
                    },
                  ) ??
                  SizedBox.shrink(),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Text(
                item.dueDate?.todMMM() ?? '',
                style: context.textStyles.textStyle14.copyWith(
                  color: AppColors.cTextLight,
                  height: 1,
                ),
              ),
              SizedBox(width: 5),
              item.assign != null
                  ? ShortNameWidget(name: item.assign?.name ?? '')
                  : SizedBox.shrink(),
              Spacer(),
              item.status.when(
                toDo: () => ColoredLabelWidget(
                  text: context.strings.todo,
                  background: Theme.of(context).primaryColor.withAlpha(30),
                  foreground: Theme.of(context).primaryColorDark,
                ),
                inProgress: () => ColoredLabelWidget(
                  text: context.strings.inProgress,
                  background: Theme.of(context).primaryColor.withAlpha(150),
                  foreground: Colors.white,
                ),
                done: () => ColoredLabelWidget(
                  text: context.strings.done,
                  background: Theme.of(context).primaryColor,
                  foreground: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

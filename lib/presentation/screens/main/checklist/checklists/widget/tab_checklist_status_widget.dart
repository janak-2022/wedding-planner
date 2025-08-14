import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabChecklistStatusWidget extends BaseTabContainerWidget {
  const TabChecklistStatusWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChecklistCubit>();

    return RefreshIndicator(
      key: cubit.statusRefreshKey,
      onRefresh: () async =>
          await cubit.getChecklists(tab: CheckListTabs.status, refresh: true),
      child: BlocBuilder<ChecklistCubit, ChecklistState>(
        buildWhen: (_, state) => state.maybeWhen(
          loading: () => cubit.status.value.isEmpty,
          refresh: () => false,
          orElse: () => true,
        ),
        builder: (context, state) {
          return state.maybeWhen(
            success: () => ValueListenableBuilder(
              valueListenable: cubit.status,
              builder: (_, snapshot, _) {
                return ListView(
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                  children: [
                    _CountsHeaderWidget(),
                    SizedBox(height: 16),
                    snapshot.isNotEmpty
                        ? _ChecklistContentWidget(
                            items: snapshot,
                            onTap: (value) {
                              cubit.onCreateCheckList(context, id: value.id);
                            },
                            onSelect: (value, index) {
                              final index = snapshot.indexWhere(
                                (e) => e.groupName == value.groupName,
                              );

                              if (index >= 0) {
                                final data = [...snapshot]..[index] = value;
                                cubit.status.value = data;
                                cubit.onUpdateCounter();
                              }
                            },
                          )
                        : Padding(
                            padding: const EdgeInsets.only(top: 100),
                            child: NoDataFoundWidget(
                              image: AppImages.imgNoEventData,
                              title: context.strings.noEventTitle,
                              description: context.strings.noEventDescription,
                            ),
                          ),
                    SizedBox(height: cubit.selection.value ? 80 : 70),
                  ],
                );
              },
            ),
            failed: (error) {
              return Center(
                child: NoDataFoundWidget(
                  image: AppImages.imgNoEventData,
                  title: context.strings.noEventTitle,
                  description: context.strings.noEventDescription,
                ),
              );
            },
            orElse: () => Center(child: LoadingWidget()),
          );
        },
      ),
    );
  }
}

class _CountsHeaderWidget extends StatelessWidget {
  const _CountsHeaderWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChecklistCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.counts,
      builder: (context, snapshot, _) {
        final counts = snapshot.getChecklistStatus(context);

        return CountHeaderWidget(
          title: context.strings.totalTasks,
          total: snapshot.total.toString(),
          items: List.generate(counts.length, (index) {
            return CountData(
              count: counts[index].count,
              name: counts[index].groupName,
            );
          }),
        );
      },
    );
  }
}

class _ChecklistContentWidget extends StatelessWidget {
  const _ChecklistContentWidget({
    required this.items,
    required this.onTap,
    required this.onSelect,
  });

  final List<ChecklistGroup> items;
  final void Function(Checklist item) onTap;
  final void Function(ChecklistGroup item, int index) onSelect;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChecklistCubit>();

    return ListView.separated(
      itemCount: items.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (_, __) => SizedBox(height: 10),
      itemBuilder: (_, index) {
        final item = items[index];

        final status = TaskStatus.fromString(item.groupName);

        return CollapsibleSectionWidget(
          key: ValueKey(item.groupName),
          title: status?.localizedValue(context) ?? '',
          count: item.count.toString(),
          selectionWidget: cubit.selection.value
              ? Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: CheckboxWidget(
                    value: item.selected,
                    size: 20,
                    onChanged: (value) {
                      onSelect.call(item.toggleSelection(value), index);
                    },
                  ),
                )
              : SizedBox.shrink(),
          content: _ChecklistsWidget(
            items: item.checklists,
            onTap: (value, i) {
              if (cubit.selection.value) {
                final items = [...item.checklists]..[i] = value;
                onSelect.call(item.copyWith(checklists: items), index);
              } else {
                onTap.call(value);
              }
            },
          ),
        );
      },
    );
  }
}

class _ChecklistsWidget extends StatelessWidget {
  const _ChecklistsWidget({required this.items, required this.onTap});

  final List<Checklist> items;
  final void Function(Checklist item, int index) onTap;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChecklistCubit>();

    return ListView.separated(
      itemCount: items.length,
      shrinkWrap: true,
      padding: EdgeInsets.only(left: 16, top: items.isNotEmpty ? 10 : 0),
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (_, _) => SizedBox(height: 10),
      itemBuilder: (context, index) {
        final item = items[index];

        return InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            if (cubit.selection.value) {
              onTap.call(item.copyWith(selected: !item.selected), index);
            } else {
              onTap.call(item, index);
            }
          },
          child: _ChecklistTaskWidget(
            item: item,
            onSelect: (item) => onTap.call(item, index),
          ),
        );
      },
    );
  }
}

class _ChecklistTaskWidget extends StatelessWidget {
  const _ChecklistTaskWidget({required this.item, required this.onSelect});

  final Checklist item;
  final void Function(Checklist item) onSelect;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChecklistCubit>();

    return ContainerWidget(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          cubit.selection.value
              ? Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: CheckboxWidget(
                    value: item.selected,
                    size: 20,
                    onChanged: (value) {
                      onSelect.call(item.copyWith(selected: value));
                    },
                  ),
                )
              : SizedBox.shrink(),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: context.textStyles.textStyle14.copyWith(
                    fontWeight: FontWeight.w500,
                    height: 1,
                  ),
                ),
                _CheckListRowWidget(item: item),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CheckListRowWidget extends StatelessWidget {
  const _CheckListRowWidget({required this.item});

  final Checklist item;

  @override
  Widget build(BuildContext context) {
    if (item.dueDate != null ||
        item.assign != null ||
        item.priority == TaskPriority.high) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 8),
          Row(
            children: [
              Text(
                item.dueDate?.todMMMYyyy() ?? '',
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
              item.priority?.when(
                    low: () => SizedBox.shrink(),
                    medium: () => SizedBox.shrink(),
                    high: () {
                      return SvgPicture.asset(
                        AppIcons.icFlag,
                        height: 20,
                        width: 20,
                      );
                    },
                  ) ??
                  SizedBox.shrink(),
            ],
          ),
        ],
      );
    }
    return SizedBox.shrink();
  }
}

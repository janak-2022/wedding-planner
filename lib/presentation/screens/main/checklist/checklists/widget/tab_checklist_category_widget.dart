import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:primer_progress_bar/primer_progress_bar.dart';

class TabChecklistCategoryWidget extends BaseTabContainerWidget {
  const TabChecklistCategoryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChecklistCubit>();

    return RefreshIndicator(
      key: cubit.categoryRefreshKey,
      onRefresh: () async =>
          await cubit.getChecklists(tab: CheckListTabs.category, refresh: true),
      child: BlocBuilder<ChecklistCubit, ChecklistState>(
        buildWhen: (_, state) => state.maybeWhen(
          loading: () => cubit.categories.value.isEmpty,
          refresh: () => false,
          orElse: () => true,
        ),
        builder: (context, state) {
          return state.maybeWhen(
            success: () => ValueListenableBuilder(
              valueListenable: cubit.categories,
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
                              final items = [...snapshot]..[index] = value;
                              cubit.categories.value = items;
                              cubit.onUpdateCounter();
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
            failed: (error) => Center(
              child: FirstPageErrorWidget(
                message: context.strings.erChecklistMessage,
                onRetry: () => cubit.init(),
              ),
            ),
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
        final group = items[index];

        return _CollapsibleSectionWidget(
          item: group,
          selectionWidget: cubit.selection.value
              ? Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: CheckboxWidget(
                    value: group.selected,
                    size: 20,
                    onChanged: (value) {
                      onSelect.call(group.toggleSelection(value), index);
                    },
                  ),
                )
              : SizedBox.shrink(),
          content: ListView.separated(
            itemCount: group.checklists.length,
            shrinkWrap: true,
            padding: EdgeInsets.only(left: 16, top: 10),
            physics: NeverScrollableScrollPhysics(),
            separatorBuilder: (_, _) => SizedBox(height: 10),
            itemBuilder: (context, i) {
              final item = group.checklists[i];

              return _ChecklistTaskWidget(
                item: item,
                onTap: (Checklist value) => onTap.call(value),
                onSelect: (Checklist value) {
                  final items = [...group.checklists]..[i] = value;
                  onSelect.call(group.copyWith(checklists: items), index);
                },
              );
            },
          ),
        );
      },
    );
  }
}

class _CollapsibleSectionWidget extends StatefulWidget {
  const _CollapsibleSectionWidget({
    required this.content,
    required this.item,
    this.selectionWidget = const SizedBox.shrink(),
  });

  final Widget content;
  final ChecklistGroup item;
  final Widget selectionWidget;

  @override
  State<_CollapsibleSectionWidget> createState() =>
      _CollapsibleSectionWidgetState();
}

class _CollapsibleSectionWidgetState extends State<_CollapsibleSectionWidget> {
  final _isExpanded = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _isExpanded.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final done = widget.item.checklists
        .where((e) => e.status == TaskStatus.done)
        .length;

    final inProgress = widget.item.checklists
        .where((e) => e.status == TaskStatus.inProgress)
        .length;

    final todo = widget.item.checklists
        .where((e) => e.status == TaskStatus.toDo)
        .length;

    final total = widget.item.checklists.length;

    final color = Theme.of(context).primaryColor;

    final icon = CategoryIcon.fromName(widget.item.groupIcon);

    return ValueListenableBuilder(
      valueListenable: _isExpanded,
      builder: (context, snapshot, _) {
        return Column(
          children: [
            InkWell(
              onTap: () => _isExpanded.value = !snapshot,
              splashColor: Colors.transparent,
              child: ContainerWidget(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    widget.selectionWidget,
                    icon != null
                        ? CategoryIconWidget(icon: icon)
                        : SvgPicture.asset(AppIcons.icCategory),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                widget.item.groupName.isNotEmpty
                                    ? widget.item.groupName
                                    : context.strings.others,
                                style: context.textStyles.textStyle16.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.cTextDark,
                                  height: 1,
                                ),
                              ),
                              ...widget.item.groupName.isEmpty
                                  ? [
                                      const SizedBox(width: 6),
                                      InfoIconWidget(
                                        size: 16,
                                        tooltip: context
                                            .strings
                                            .infoChecklistCategory,
                                      ),
                                    ]
                                  : [],
                              Spacer(),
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
                          const SizedBox(height: 8),
                          PrimerProgressBar(
                            showLegend: false,
                            maxTotalValue: total > 0 ? total : 1,
                            barStyle: SegmentedBarStyle(
                              gap: 0.1,
                              size: 8,
                              padding: EdgeInsets.zero,
                            ),
                            segments: [
                              Segment(
                                value: done,
                                color: color.getColorShade(1, totalShades: 3),
                              ),
                              Segment(
                                value: inProgress,
                                color: Theme.of(
                                  context,
                                ).primaryColor.getColorShade(2, totalShades: 3),
                              ),
                              Segment(
                                value: todo,
                                color: Theme.of(
                                  context,
                                ).primaryColor.getColorShade(3, totalShades: 3),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${done}/${total} ${context.strings.tasksDone}',
                            style: context.textStyles.textStyle14.copyWith(
                              color: AppColors.cTextLight,
                              height: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 100),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: snapshot ? widget.content : const SizedBox.shrink(),
            ),
          ],
        );
      },
    );
  }
}

class _ChecklistTaskWidget extends StatelessWidget {
  const _ChecklistTaskWidget({
    required this.item,
    required this.onTap,
    required this.onSelect,
  });

  final Checklist item;
  final void Function(Checklist item) onTap;
  final void Function(Checklist item) onSelect;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChecklistCubit>();

    return InkWell(
      splashColor: Colors.transparent,
      onTap: () {
        if (cubit.selection.value) {
          onSelect.call(item.copyWith(selected: !item.selected));
        } else {
          onTap.call(item);
        }
      },
      child: ContainerWidget(
        child: Row(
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
                      (item.dueDate?.isBeforeToday ?? false) &&
                              item.status != TaskStatus.done
                          ? ColoredLabelWidget(text: context.strings.overdue)
                          : SizedBox.shrink(),
                      SizedBox(width: 5),
                      item.status.when(
                        toDo: () => ColoredLabelWidget(
                          text: context.strings.todo,
                          background: Theme.of(
                            context,
                          ).primaryColor.withAlpha(30),
                          foreground: Theme.of(context).primaryColorDark,
                        ),
                        inProgress: () => ColoredLabelWidget(
                          text: context.strings.inProgress,
                          background: Theme.of(
                            context,
                          ).primaryColor.withAlpha(150),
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
            ),
          ],
        ),
      ),
    );
  }
}

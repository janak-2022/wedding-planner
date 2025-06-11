import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:primer_progress_bar/primer_progress_bar.dart';

class TabChecklistCategoryWidget extends StatelessWidget {
  const TabChecklistCategoryWidget({super.key});

  int _countStatus(Iterable<Checklist> items, TaskStatus status) {
    return items.where((e) => e.status == status).length;
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChecklistCubit>();

    return RefreshIndicator(
      key: cubit.categoryRefreshKey,
      onRefresh: () => cubit.getChecklists(refresh: true),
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
                final items = snapshot.expand((e) => e.checklists).toList();

                return ListView(
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                  children: [
                    CountHeaderWidget(
                      title: context.strings.totalGuests,
                      items: [
                        CountData(
                          count: _countStatus(items, TaskStatus.done),
                          name: context.strings.done,
                        ),
                        CountData(
                          count: _countStatus(items, TaskStatus.inProgress),
                          name: context.strings.inProgress,
                        ),
                        CountData(
                          count: _countStatus(items, TaskStatus.toDo),
                          name: context.strings.todo,
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    _ChecklistContentWidget(
                      items: snapshot,
                      onTap: (value) {
                        cubit.onCreateChecklistTap(context, id: value.id);
                      },
                    ),
                    SizedBox(height: cubit.selection.value ? 80 : 70),
                  ],
                );
              },
            ),
            failed: (error) {
              return Center(
                child: NoDataFoundWidget(
                  image: AppIcons.icNoEventData,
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

class _ChecklistContentWidget extends StatelessWidget {
  const _ChecklistContentWidget({required this.items, required this.onTap});

  final List<ChecklistGroup> items;
  final void Function(Checklist item) onTap;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: items.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (_, __) => SizedBox(height: 10),
      itemBuilder: (_, index) {
        final item = items[index];

        return _CollapsibleSectionWidget(
          item: item,
          content: ListView.separated(
            itemCount: item.checklists.length,
            shrinkWrap: true,
            padding: EdgeInsets.only(left: 16, top: 10),
            physics: NeverScrollableScrollPhysics(),
            separatorBuilder: (_, _) => SizedBox(height: 10),
            itemBuilder: (context, index) {
              return _ChecklistTaskWidget(
                item: item.checklists[index],
                onTap: onTap,
              );
            },
          ),
        );
      },
    );
  }
}

class _CollapsibleSectionWidget extends StatefulWidget {
  const _CollapsibleSectionWidget({required this.content, required this.item});

  final Widget content;
  final ChecklistGroup item;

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
    final completed = widget.item.checklists
        .where((e) => e.status == TaskStatus.done)
        .length;

    final total = widget.item.checklists.length;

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
                            maxTotalValue: total,
                            barStyle: SegmentedBarStyle(
                              gap: 0.1,
                              size: 8,
                              padding: EdgeInsets.zero,
                            ),
                            segments: [
                              Segment(
                                value: completed,
                                color: Theme.of(context).primaryColor,
                              ),
                              Segment(
                                value: total - completed,
                                color: Theme.of(
                                  context,
                                ).primaryColor.getColorShade(10),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${completed}/${total} ${context.strings.tasksDone}',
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
  const _ChecklistTaskWidget({required this.item, required this.onTap});

  final Checklist item;
  final void Function(Checklist item) onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      onTap: () => onTap.call(item),
      child: ContainerWidget(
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
                SizedBox(width: 8),
                (item.dueDate?.isBeforeToday ?? false)
                    ? ColoredLabelWidget(text: context.strings.overdue)
                    : SizedBox.shrink(),
                Spacer(),
                item.status.when(
                  toDo: () => SizedBox(
                    width: 80,
                    child: ColoredLabelWidget(
                      text: context.strings.todo,
                      background: Theme.of(context).primaryColor.withAlpha(30),
                      foreground: Theme.of(context).primaryColorDark,
                    ),
                  ),
                  inProgress: () => SizedBox(
                    width: 80,
                    child: ColoredLabelWidget(
                      text: context.strings.inProgress,
                      background: Theme.of(context).primaryColor.withAlpha(150),
                      foreground: Colors.white,
                    ),
                  ),
                  done: () => SizedBox(
                    width: 80,
                    child: ColoredLabelWidget(
                      text: context.strings.done,
                      background: Theme.of(context).primaryColor,
                      foreground: Colors.white,
                    ),
                  ),
                ),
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
                item.priority.when(
                  low: () => SizedBox.shrink(),
                  medium: () => SizedBox.shrink(),
                  high: () {
                    return SvgPicture.asset(
                      AppIcons.icFlag,
                      height: 20,
                      width: 20,
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

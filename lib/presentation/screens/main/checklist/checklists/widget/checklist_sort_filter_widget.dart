import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class ChecklistSortFilterWidget extends StatefulWidget {
  const ChecklistSortFilterWidget({required this.data});

  final ChecklistFilterData data;

  @override
  State<ChecklistSortFilterWidget> createState() =>
      _ChecklistSortFilterWidgetState();
}

class _ChecklistSortFilterWidgetState extends State<ChecklistSortFilterWidget> {
  final data = ValueNotifier<ChecklistFilterData>(ChecklistFilterData());

  @override
  void initState() {
    super.initState();
    data.value = widget.data;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 20),
          Text(
            context.strings.sortAndFilter,
            style: context.textStyles.textStyle24.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: ValueListenableBuilder(
              valueListenable: data,
              builder: (context, snapshot, _) {
                return SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _ChecklistSortByWidget(
                        data: snapshot.sortBy,
                        onUpdate: (value) {
                          if (snapshot.sortBy == value) {
                            data.value = snapshot.copyWith(sortBy: null);
                          } else {
                            data.value = snapshot.copyWith(sortBy: value);
                          }
                        },
                      ),
                      SizedBox(height: 16),
                      _StatusFilterWidget(
                        item: snapshot.status,
                        onSelect: (value) {
                          if (snapshot.status == value) {
                            data.value = snapshot.copyWith(status: null);
                          } else {
                            data.value = snapshot.copyWith(status: value);
                          }
                        },
                      ),
                      SizedBox(height: 16),
                      _PriorityFilterWidget(
                        item: snapshot.priority,
                        onSelect: (value) {
                          /*data.value = snapshot.copyWith(priority: value);*/
                          if (snapshot.priority == value) {
                            data.value = snapshot.copyWith(priority: null);
                          } else {
                            data.value = snapshot.copyWith(priority: value);
                          }
                        },
                      ),
                      SizedBox(height: 16),
                      _DateFilterWidget(
                        startDate: snapshot.startDate,
                        endDate: snapshot.endDate,
                        onSelect: (startDate, endDate) {
                          data.value = snapshot.copyWith(
                            startDate: startDate,
                            endDate: endDate,
                          );
                        },
                      ),
                      SizedBox(height: 10),
                      _DueDateFilterWidget(
                        item: snapshot.dueDate,
                        onSelect: (value) {
                          if (snapshot.dueDate == value) {
                            data.value = snapshot.copyWith(dueDate: null);
                          } else {
                            data.value = snapshot.copyWith(dueDate: value);
                          }
                        },
                      ),
                      SizedBox(height: 16),
                      _CategoryFilterWidget(
                        item: snapshot.category,
                        onSelect: (value) {
                          if (snapshot.category == value) {
                            data.value = snapshot.copyWith(category: null);
                          } else {
                            data.value = snapshot.copyWith(category: value);
                          }
                        },
                      ),
                      SizedBox(height: 10),
                      _UsersFilterWidget(
                        item: snapshot.owner,
                        onSelect: (value) {
                          if (snapshot.owner == value) {
                            data.value = snapshot.copyWith(owner: null);
                          } else {
                            data.value = snapshot.copyWith(owner: value);
                          }
                        },
                      ),
                      SizedBox(height: 16),
                      _TagsFilterWidget(
                        items: snapshot.tags,
                        onSelect: (value) {
                          if (snapshot.tags.contains(value)) {
                            data.value = snapshot.copyWith(
                              tags: [...snapshot.tags]..remove(value),
                            );
                          } else {
                            data.value = snapshot.copyWith(
                              tags: [...snapshot.tags, value],
                            );
                          }
                        },
                      ),
                      SizedBox(height: 30),
                    ],
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 20),
          Row(
            children: [
              SizedBox(width: 20),
              Expanded(
                child: ButtonWidget.outline(
                  text: context.strings.reset,
                  autoResize: false,
                  onPressed: () => data.value = ChecklistFilterData(),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: ButtonWidget.elevated(
                  text: context.strings.apply,
                  autoResize: false,
                  onPressed: () => context.pop(data.value),
                ),
              ),
              SizedBox(width: 20),
            ],
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _ChecklistSortByWidget extends StatelessWidget {
  const _ChecklistSortByWidget({this.data, required this.onUpdate});

  final DropDown? data;
  final void Function(DropDown? value) onUpdate;

  @override
  Widget build(BuildContext context) {
    final List<DropDown> guests = [
      DropDown(id: '1', name: context.strings.sortNewestFirst),
      DropDown(id: '2', name: context.strings.sortOldestFirst),
      DropDown(id: '3', name: context.strings.sortNameAToZ),
      DropDown(id: '4', name: context.strings.sortNameZToA),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.strings.sortBy,
          style: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 10),
        CustomFormDropdownButton2<DropDown>(
          value: data,
          dropdownItems: guests,
          hint: context.strings.sortByHint,
          onChanged: (value) => onUpdate.call(value),
          itemBuilder: (item, index) {
            return Row(
              children: [
                Text(item.name, style: context.textStyles.textStyle16),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _StatusFilterWidget extends StatelessWidget {
  const _StatusFilterWidget({this.item, required this.onSelect});

  final TaskStatus? item;
  final void Function(TaskStatus value) onSelect;

  @override
  Widget build(BuildContext context) {
    final segments = [
      SegmentData(title: context.strings.todo),
      SegmentData(title: context.strings.inProgress),
      SegmentData(title: context.strings.done),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.strings.filter,
          style: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 10),
        SegmentButtonsWidget(
          selected: item?.when(
            toDo: () => segments[0],
            inProgress: () => segments[1],
            done: () => segments[2],
          ),
          segments: segments,
          onTabSelected: (value, index) =>
              onSelect.call(TaskStatus.values[index]),
        ),
      ],
    );
  }
}

class _PriorityFilterWidget extends StatelessWidget {
  const _PriorityFilterWidget({this.item, required this.onSelect});

  final TaskPriority? item;
  final void Function(TaskPriority value) onSelect;

  @override
  Widget build(BuildContext context) {
    final segments = [
      SegmentData(title: context.strings.low),
      SegmentData(title: context.strings.medium),
      SegmentData(title: context.strings.high, icon: AppIcons.icFlag),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.strings.priority,
          style: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 10),
        SegmentButtonsWidget(
          selected: item?.when(
            low: () => segments[0],
            medium: () => segments[1],
            high: () => segments[2],
          ),
          segments: segments,
          onTabSelected: (value, index) =>
              onSelect.call(TaskPriority.values[index]),
        ),
      ],
    );
  }
}

class _DateFilterWidget extends StatelessWidget {
  const _DateFilterWidget({
    this.startDate,
    this.endDate,
    required this.onSelect,
  });

  final DateTime? startDate;
  final DateTime? endDate;
  final void Function(DateTime?, DateTime?) onSelect;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.strings.date,
          style: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: DatePickerWidget(
                selected: startDate,
                enablePastDates: true,
                hintText: context.strings.startDate,
                onDateChange: (value) => onSelect.call(value, endDate),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: DatePickerWidget(
                selected: endDate,
                enablePastDates: true,
                hintText: context.strings.endDate,
                onDateChange: (value) => onSelect.call(startDate, value),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _DueDateFilterWidget extends StatelessWidget {
  const _DueDateFilterWidget({this.item, required this.onSelect});

  final DueStatus? item;
  final void Function(DueStatus value) onSelect;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildDueStatusOption(
          context,
          status: DueStatus.overDue,
          selected: item == DueStatus.overDue,
          onSelect: onSelect,
        ),
        SizedBox(width: 10),
        _buildDueStatusOption(
          context,
          status: DueStatus.dueThisMonth,
          selected: item == DueStatus.dueThisMonth,
          onSelect: onSelect,
        ),
      ],
    );
  }

  Widget _buildDueStatusOption(
    BuildContext context, {
    required DueStatus status,
    required bool selected,
    required void Function(DueStatus) onSelect,
  }) {
    return Expanded(
      child: InkWell(
        splashColor: Colors.transparent,
        onTap: () => onSelect.call(status),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
          decoration: BoxDecoration(
            color: selected
                ? Theme.of(context).primaryColor
                : AppColors.cTabBackground,
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.center,
          child: Row(
            children: [
              SvgPicture.asset(
                status.when(
                  overDue: () => AppIcons.icFilterOverdue,
                  dueThisMonth: () => AppIcons.icFilterDueMonth,
                ),
                width: 24,
                height: 24,
                colorFilter: ColorFilter.mode(
                  selected ? Colors.white : AppColors.cTextLight,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: AutoSizeText(
                  status.when(
                    overDue: () => context.strings.overdue,
                    dueThisMonth: () => context.strings.dueThisMonth,
                  ),
                  style: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w600,
                    color: selected ? Colors.white : AppColors.cTextLight,
                  ),
                  minFontSize: 10,
                  maxFontSize: 16,
                  maxLines: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryFilterWidget extends StatelessWidget {
  const _CategoryFilterWidget({this.item, required this.onSelect});

  final Category? item;
  final void Function(Category? value) onSelect;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CategoriesCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.items,
      builder: (context, snapshot, _) {
        return CustomFormDropdownButton2<Category>(
          hint: context.strings.selectCategory,
          value: item,
          hintIcon: SvgPicture.asset(AppIcons.icCategory),
          dropdownItems: snapshot,
          onChanged: (value) => onSelect.call(value),
          itemBuilder: (item, index) {
            final icons = CategoryIcon.fromName(item.icon);

            return Row(
              children: [
                icons != null
                    ? CategoryIconWidget(icon: icons, size: 24)
                    : SvgPicture.asset(AppIcons.icCategory),
                const SizedBox(width: 10),
                Text(item.name, style: context.textStyles.textStyle16),
              ],
            );
          },
          selectedItemBuilder: (item, index) {
            final icons = CategoryIcon.fromName(item.icon);

            return Row(
              children: [
                icons != null
                    ? CategoryIconWidget(icon: icons)
                    : SvgPicture.asset(AppIcons.icCategory),
                const SizedBox(width: 10),
                Text(item.name, style: context.textStyles.textStyle16),
              ],
            );
          },
        );
      },
    );
  }
}

class _UsersFilterWidget extends StatelessWidget {
  const _UsersFilterWidget({this.item, required this.onSelect});

  final DropDown? item;
  final void Function(DropDown? value) onSelect;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<UsersCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.items,
      builder: (context, snapshot, _) {
        return CustomFormDropdownButton2<DropDown>(
          hint: context.strings.selectTaskOwner,
          value: item,
          hintIcon: SvgPicture.asset(
            AppIcons.icPersonMale,
            width: 18,
            height: 18,
          ),
          dropdownItems: snapshot,
          onChanged: (value) => onSelect.call(value),
          itemBuilder: (item, index) {
            return Row(
              children: [
                Text(item.name, style: context.textStyles.textStyle16),
              ],
            );
          },
          selectedItemBuilder: (item, index) {
            return Row(
              children: [
                SvgPicture.asset(AppIcons.icPersonMale, width: 18, height: 18),
                const SizedBox(width: 10),
                Text(item.name, style: context.textStyles.textStyle16),
              ],
            );
          },
        );
      },
    );
  }
}

class _TagsFilterWidget extends StatelessWidget {
  const _TagsFilterWidget({required this.items, required this.onSelect});

  final List<DropDown> items;
  final void Function(DropDown value) onSelect;

  @override
  Widget build(BuildContext context) {
    return items.isNotEmpty
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.strings.tags,
                style: context.textStyles.textStyle16.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 6),
              TagsBuilderWidget(
                selected: items,
                onTap: (value) => onSelect.call(value),
              ),
            ],
          )
        : SizedBox.shrink();
  }
}

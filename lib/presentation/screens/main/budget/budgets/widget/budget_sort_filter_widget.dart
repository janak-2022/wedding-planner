import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class BudgetSortFilterWidget extends StatefulWidget {
  const BudgetSortFilterWidget({required this.data});

  final BudgetFilterData data;

  @override
  State<BudgetSortFilterWidget> createState() => _BudgetSortFilterWidgetState();
}

class _BudgetSortFilterWidgetState extends State<BudgetSortFilterWidget> {
  final data = ValueNotifier<BudgetFilterData>(BudgetFilterData());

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
                      _BudgetSortByWidget(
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
                      SizedBox(height: 16),
                      _PriceRangeWidget(
                        item: snapshot.price,
                        onChange: (values) {
                          data.value = snapshot.copyWith(price: values);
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
                  onPressed: () => data.value = BudgetFilterData(),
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

class _BudgetSortByWidget extends StatelessWidget {
  const _BudgetSortByWidget({this.data, required this.onUpdate});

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

  final BudgetStatus? item;
  final void Function(BudgetStatus value) onSelect;

  @override
  Widget build(BuildContext context) {
    final segments = [
      SegmentData(title: context.strings.planning),
      SegmentData(title: context.strings.booked),
      SegmentData(title: context.strings.paid),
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
            planning: () => segments[0],
            booked: () => segments[1],
            paid: () => segments[2],
          ),
          segments: segments,
          onTabSelected: (value, index) =>
              onSelect.call(BudgetStatus.values[index]),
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

class _PriceRangeWidget extends StatelessWidget {
  const _PriceRangeWidget({required this.item, required this.onChange});

  final Range item;
  final void Function(Range value) onChange;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.strings.price,
          style: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 10),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 6),
          child: ProfileBuilderWidget(
            builder: (context, data) {
              return Text(
                '${data.getCurrency().symbol}${item.min} - ${data.getCurrency().symbol}${item.max}',
                style: context.textStyles.textStyle12.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              );
            },
          ),
        ),
        SizedBox(height: 5),
        RangeSlider(
          values: RangeValues(item.min.toDouble(), item.max.toDouble()),
          min: Constants.budget.min.toDouble(),
          max: Constants.budget.max.toDouble(),
          divisions: Constants.budget.max,
          onChanged: (RangeValues values) {
            onChange.call(
              Range(min: values.start.toInt(), max: values.end.toInt()),
            );
          },
        ),
      ],
    );
  }
}

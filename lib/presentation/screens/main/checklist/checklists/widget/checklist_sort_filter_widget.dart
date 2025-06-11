import 'package:flutter/material.dart';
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
                          data.value = snapshot.copyWith(sortBy: value);
                        },
                      ),
                      SizedBox(height: 10),
                      SizedBox(height: 10),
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
                      SizedBox(height: 10),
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
        ],
      ),
    );
  }
}

class _ChecklistSortByWidget extends StatelessWidget {
  const _ChecklistSortByWidget({required this.data, required this.onUpdate});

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

class _TagsFilterWidget extends StatelessWidget {
  const _TagsFilterWidget({required this.items, required this.onSelect});

  final List<DropDown> items;
  final void Function(DropDown value) onSelect;

  @override
  Widget build(BuildContext context) {
    return Column(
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
    );
  }
}

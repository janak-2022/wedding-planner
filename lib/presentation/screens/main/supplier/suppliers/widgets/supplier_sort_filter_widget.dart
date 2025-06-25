import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class SupplierSortFilterWidget extends StatefulWidget {
  const SupplierSortFilterWidget({required this.data});

  final SupplierFilterData data;

  @override
  State<SupplierSortFilterWidget> createState() => _SupplierSortFilterWidgetState();
}

class _SupplierSortFilterWidgetState extends State<SupplierSortFilterWidget> {
  final data = ValueNotifier<SupplierFilterData>(SupplierFilterData());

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
                      _SupplierSortByWidget(
                        data: snapshot.sortBy,
                        onUpdate: (value) {
                          data.value = snapshot.copyWith(sortBy: value);
                        },
                      ),
                      SizedBox(height: 16),
                      _StatusFilterWidget(
                        item: snapshot.status,
                        onSelect: (value) {
                          data.value = snapshot.copyWith(status: value);
                        },
                      ),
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
                  onPressed: () => data.value = SupplierFilterData(),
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

class _SupplierSortByWidget extends StatelessWidget {
  const _SupplierSortByWidget({this.data, required this.onUpdate});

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
          style: context.textStyles.textStyle16.copyWith(fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 10),
        CustomFormDropdownButton2<DropDown>(
          value: data,
          dropdownItems: guests,
          hint: context.strings.sortByHint,
          onChanged: (value) => onUpdate.call(value),
          itemBuilder: (item, index) {
            return Row(children: [Text(item.name, style: context.textStyles.textStyle16)]);
          },
        ),
      ],
    );
  }
}

class _StatusFilterWidget extends StatelessWidget {
  const _StatusFilterWidget({this.item, required this.onSelect});

  final SupplierStatus? item;
  final void Function(SupplierStatus value) onSelect;

  @override
  Widget build(BuildContext context) {
    final segments = [
      SegmentData(title: context.strings.identified),
      SegmentData(title: context.strings.requested),
      SegmentData(title: context.strings.rejected),
      SegmentData(title: context.strings.booked),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.strings.filter,
          style: context.textStyles.textStyle16.copyWith(fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 10),
        SegmentButtonsWidget(
          selected: item?.when(
            identified: () => segments[0],
            requested: () => segments[1],
            rejected: () => segments[2],
            booked: () => segments[3],
          ),
          segments: segments,
          onTabSelected: (value, index) => onSelect.call(SupplierStatus.values[index]),
        ),
      ],
    );
  }
}

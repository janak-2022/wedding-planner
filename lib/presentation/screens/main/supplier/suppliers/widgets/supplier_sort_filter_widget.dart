import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class SupplierSortFilterWidget extends StatefulWidget {
  const SupplierSortFilterWidget({required this.data});

  final SupplierFilterData data;

  @override
  State<SupplierSortFilterWidget> createState() =>
      _SupplierSortFilterWidgetState();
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
                    children: [],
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

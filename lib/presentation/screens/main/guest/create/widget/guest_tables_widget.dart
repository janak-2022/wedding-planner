import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestTablesWidget extends StatelessWidget {
  const GuestTablesWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return ValueListenableBuilder(
      valueListenable: context.read<TableCubit>().items,
      builder: (context, items, _) {
        return ValueListenableBuilder(
          valueListenable: cubit.table,
          builder: (context, snapshot, _) {
            return CustomDropdownButton2<DropDown>(
              hint: context.strings.table,
              value: snapshot,
              hintIcon: SvgPicture.asset(AppIcons.icTable),
              dropdownItems: items,
              onChanged: (value) => cubit.table.value = value,
              itemBuilder: (item, index) {
                return Row(
                  children: [
                    Text(item.name, style: context.textStyles.textStyle16),
                    Spacer(),
                    Text(
                      '${item.allocated}/${item.capacity}',
                      style: context.textStyles.textStyle16,
                    ),
                    SizedBox(width: 30),
                    InkWell(
                      child: SvgPicture.asset(
                        AppIcons.icEditDropdown,
                        width: 18,
                        height: 18,
                      ),
                      onTap: () {
                        _showTableBottomSheetDialog(context, item: item);
                      },
                    ),
                  ],
                );
              },
              selectedItemBuilder: (item, index) {
                return Row(
                  children: [
                    SvgPicture.asset(AppIcons.icTable),
                    const SizedBox(width: 10),
                    Text(item.name, style: context.textStyles.textStyle16),
                    Spacer(),
                    Text(
                      '${item.allocated}/${item.capacity}',
                      style: context.textStyles.textStyle16,
                    ),
                    SizedBox(width: 10),
                  ],
                );
              },
              bottomWidget: BlueAddTextButtonInfoWidget(
                text: context.strings.addNewTable,
                onPressed: () => _showTableBottomSheetDialog(context),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _showTableBottomSheetDialog(
    BuildContext context, {
    DropDown? item,
  }) async {
    await showBottomSheetDialog<DropDown>(
      context,
      isScrollControlled: false,
      initialChildSize: 0.5,
      child: _TableCreateWidget(item: item),
    );
  }
}

class _TableCreateWidget extends StatefulWidget {
  const _TableCreateWidget({this.item});

  final DropDown? item;

  @override
  State<_TableCreateWidget> createState() => _TableCreateWidgetState();
}

class _TableCreateWidgetState extends State<_TableCreateWidget> {
  final formKey = GlobalKey<FormState>();

  final name = TextEditingController();
  final capacity = TextEditingController();

  @override
  void initState() {
    super.initState();
    name.text = widget.item?.name ?? '';
    capacity.text = widget.item?.capacity.toString() ?? '';
  }

  @override
  void dispose() {
    name.dispose();
    capacity.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TableCubit>();

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      child: Form(
        key: formKey,
        child: ValueListenableBuilder(
          valueListenable: cubit.isLoading,
          builder: (context, snapshot, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.item != null
                      ? context.strings.updateTable
                      : context.strings.addNewTable,
                  style: context.textStyles.textStyle22.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: InputTextWidget(
                        controller: name,
                        hintText: context.strings.tableName,
                        prefixIcon: SvgPicture.asset(AppIcons.icTable),
                        enabled: !snapshot,
                        validator: (value) =>
                            context.validator.validateEmptyField(
                              value,
                              context.strings.erTableNameEmpty,
                            ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: InputTextWidget(
                        controller: capacity,
                        hintText: context.strings.tableCapacity,
                        prefixIcon: SvgPicture.asset(AppIcons.icCapacity),
                        enabled: !snapshot,
                        validator: (value) =>
                            context.validator.validateEmptyField(
                              value,
                              context.strings.erTableCapacityEmpty,
                            ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                ButtonWidget(
                  text: widget.item != null
                      ? context.strings.update
                      : context.strings.add,
                  autoResize: false,
                  state: snapshot ? ButtonState.loading : ButtonState.enable,
                  onPressed: () {
                    if (formKey.currentState?.validate() ?? false) {
                      if (widget.item == null) {
                        cubit.onCreateTable(
                          context,
                          name: name.text,
                          capacity: capacity.text,
                        );
                      } else {
                        cubit.onUpdateTable(
                          context,
                          id: widget.item?.id ?? '',
                          name: name.text,
                          capacity: capacity.text,
                        );
                      }
                    }
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

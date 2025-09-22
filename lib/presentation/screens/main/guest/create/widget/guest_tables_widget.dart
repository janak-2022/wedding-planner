import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestTablesWidget extends StatelessWidget {
  const GuestTablesWidget({
    required this.table,
    this.editable = true,
    this.deselectable = false,
  });

  final ValueNotifier<DropDown?> table;
  final bool editable;
  final bool deselectable;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: context.read<TableCubit>().items,
      builder: (context, items, _) {
        return ValueListenableBuilder(
          valueListenable: table,
          builder: (context, snapshot, _) {
            return CustomFormDropdownButton2<DropDown>(
              hint: context.strings.table,
              value: items.contains(snapshot) ? snapshot : null,
              hintIcon: SvgPicture.asset(AppIcons.icTable),
              dropdownItems: items,
              onChanged: (value) {
                if (deselectable && table.value == value) {
                  table.value = null;
                } else {
                  table.value = value;
                }
              },
              itemBuilder: (item, index) {
                return Row(
                  children: [
                    Text(item.name, style: context.textStyles.textStyle16),
                    Spacer(),
                    Text(
                      '${item.allocated}/${item.capacity}',
                      style: context.textStyles.textStyle16,
                    ),
                    ...editable
                        ? [
                            SizedBox(width: 30),
                            InkWell(
                              child: SvgPicture.asset(
                                AppIcons.icEditDropdown,
                                width: 18,
                                height: 18,
                              ),
                              onTap: () {
                                _showTableBottomSheetDialog(
                                  context,
                                  item: item,
                                );
                              },
                            ),
                          ]
                        : [],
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
                      context.strings.outOf.format([
                        item.allocated,
                        item.capacity,
                      ]),
                      style: context.textStyles.textStyle16,
                    ),
                    SizedBox(width: 10),
                  ],
                );
              },
              bottomWidget: editable
                  ? AddTextButtonInfoWidget(
                      text: context.strings.addNewTable,
                      tooltip: context.strings.infoGuestTables,
                      onPressed: () => _showTableBottomSheetDialog(context),
                    )
                  : null,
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
    final result = await showFixedHeightBottomSheetDialog<DropDown>(
      context,
      fixedHeight: 320,
      child: _TableCreateWidget(item: item),
    );

    if (result != null) {
      table.value = result;
    }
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
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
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
                      ? context.strings.editTable
                      : context.strings.addNewTable,
                  style: context.textStyles.textStyle22.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 16),
                InputTextWidget(
                  controller: name,
                  hintText: context.strings.enterTableName,
                  prefixIcon: SvgPicture.asset(AppIcons.icTable),
                  enabled: !snapshot,
                  textInputAction: TextInputAction.next,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) => context.validator.validateEmptyField(
                    value,
                    context.strings.erTableNameEmpty,
                  ),
                ),
                SizedBox(height: 16),
                InputTextWidget(
                  controller: capacity,
                  hintText: context.strings.enterTableCapacity,
                  prefixIcon: SvgPicture.asset(AppIcons.icCapacity),
                  enabled: !snapshot,
                  textInputAction: TextInputAction.done,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) => context.validator.validateEmptyField(
                    value,
                    context.strings.erTableCapacityEmpty,
                  ),
                ),
                Spacer(),
                ButtonWidget.elevated(
                  text: context.strings.save,
                  autoResize: false,
                  state: snapshot ? ButtonState.loading : ButtonState.enable,
                  onPressed: () {
                    if (formKey.currentState?.validate() ?? false) {
                      if (widget.item == null) {
                        cubit.onCreateTable(
                          context,
                          name: name.text.trim(),
                          capacity: capacity.text,
                        );
                      } else {
                        cubit.onUpdateTable(
                          context,
                          id: widget.item?.id ?? '',
                          name: name.text.trim(),
                          capacity: capacity.text,
                        );
                      }
                    }
                  },
                ),
                SizedBox(height: 10),
              ],
            );
          },
        ),
      ),
    );
  }
}

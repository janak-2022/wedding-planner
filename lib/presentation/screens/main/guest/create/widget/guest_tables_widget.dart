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
      valueListenable: context.read<DropDownCubit>().tables,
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
                      onTap: () {},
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

  Future<void> _showTableBottomSheetDialog(BuildContext context) async {
    final cubit = context.read<CreateGuestCubit>();

    final result = await showBottomSheetDialog<DropDown>(
      context,
      isScrollControlled: false,
      initialChildSize: 0.5,
      child: _TableCreateWidget(cubit),
    );

    if (result != null) {
      final cubit = context.read<DropDownCubit>();
      cubit.tables.value = [result, ...cubit.tables.value];
      logger.fine(result);
    }
  }
}

class _TableCreateWidget extends StatefulWidget {
  const _TableCreateWidget(this.cubit);

  final CreateGuestCubit cubit;

  @override
  State<_TableCreateWidget> createState() => _TableCreateWidgetState();
}

class _TableCreateWidgetState extends State<_TableCreateWidget> {
  final formKey = GlobalKey<FormState>();

  final name = TextEditingController();
  final capacity = TextEditingController();

  @override
  void dispose() {
    name.dispose();
    capacity.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      child: Form(
        key: formKey,
        child: ValueListenableBuilder(
          valueListenable: widget.cubit.isLoading,
          builder: (context, snapshot, _) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.strings.addNewTable,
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
                              context.strings.erTableName,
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
                              context.strings.erTableCapacity,
                            ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                ButtonWidget(
                  text: context.strings.add,
                  autoResize: false,
                  state: snapshot ? ButtonState.loading : ButtonState.enable,
                  onPressed: () {
                    if (formKey.currentState?.validate() ?? false) {
                      widget.cubit.createTable(
                        context,
                        name: name.text,
                        capacity: capacity.text,
                      );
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

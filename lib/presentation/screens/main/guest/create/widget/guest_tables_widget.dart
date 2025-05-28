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
    final result = await showBottomSheetDialog<String>(
      context,
      isScrollControlled: false,
      initialChildSize: 0.5,
      child: _TableAddWidget(),
    );
  }
}

class _TableAddWidget extends StatelessWidget {
  const _TableAddWidget();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.strings.addNewTable,
            style: context.textStyles.textStyle22.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: InputTextWidget(
                  controller: TextEditingController(),
                  hintText: context.strings.tableName,
                  prefixIcon: SvgPicture.asset(AppIcons.icTable),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: InputTextWidget(
                  controller: TextEditingController(),
                  hintText: context.strings.tableCapacity,
                  prefixIcon: SvgPicture.asset(AppIcons.icTable),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          ButtonWidget(
            text: context.strings.add,
            autoResize: false,
            onPressed: () {

            },
          ),
        ],
      ),
    );
  }
}

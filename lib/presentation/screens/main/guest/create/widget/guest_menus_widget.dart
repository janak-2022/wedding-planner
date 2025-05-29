import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestMenusWidget extends StatelessWidget {
  const GuestMenusWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return ValueListenableBuilder(
      valueListenable: context.read<MenuCubit>().items,
      builder: (context, items, _) {
        return ValueListenableBuilder(
          valueListenable: cubit.menu,
          builder: (context, snapshot, _) {
            return CustomDropdownButton2<DropDown>(
              hint: context.strings.menu,
              value: snapshot,
              hintIcon: SvgPicture.asset(AppIcons.icMenu),
              dropdownItems: items,
              onChanged: (value) => cubit.menu.value = value,
              itemBuilder: (item, index) {
                return Row(
                  children: [
                    Text(item.name, style: context.textStyles.textStyle16),
                    Spacer(),
                    InkWell(
                      child: SvgPicture.asset(
                        AppIcons.icEditDropdown,
                        width: 18,
                        height: 18,
                      ),
                      onTap: () {
                        _showMenuBottomSheetDialog(context, item: item);
                      },
                    ),
                  ],
                );
              },
              selectedItemBuilder: (item, index) {
                return Row(
                  children: [
                    SvgPicture.asset(AppIcons.icMenu),
                    const SizedBox(width: 10),
                    Text(item.name, style: context.textStyles.textStyle16),
                  ],
                );
              },
              bottomWidget: BlueAddTextButtonInfoWidget(
                text: context.strings.addNewMenu,
                onPressed: () => _showMenuBottomSheetDialog(context),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _showMenuBottomSheetDialog(
    BuildContext context, {
    DropDown? item,
  }) async {
    await showBottomSheetDialog<DropDown>(
      context,
      initialChildSize: 0.6,
      child: _MenuCreateWidget(item: item),
    );
  }
}

class _MenuCreateWidget extends StatefulWidget {
  const _MenuCreateWidget({this.item});

  final DropDown? item;

  @override
  State<_MenuCreateWidget> createState() => _MenuCreateWidgetState();
}

class _MenuCreateWidgetState extends State<_MenuCreateWidget> {
  final formKey = GlobalKey<FormState>();

  final name = TextEditingController();

  @override
  void initState() {
    super.initState();
    name.text = widget.item?.name ?? '';
  }

  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MenuCubit>();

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
                      ? context.strings.updateMenu
                      : context.strings.addNewMenu,
                  style: context.textStyles.textStyle22.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 16),
                InputTextWidget(
                  controller: name,
                  hintText: context.strings.enterMenu,
                  prefixIcon: SvgPicture.asset(AppIcons.icMenu),
                  enabled: !snapshot,
                  autoFocus: true,
                  textInputAction: TextInputAction.done,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) => context.validator.validateEmptyField(
                    value,
                    context.strings.erMenuNameEmpty,
                  ),
                ),
                Spacer(),
                ButtonWidget(
                  text: widget.item != null
                      ? context.strings.update
                      : context.strings.add,
                  autoResize: false,
                  state: snapshot ? ButtonState.loading : ButtonState.enable,
                  onPressed: () {
                    if (formKey.currentState?.validate() ?? false) {
                      if (widget.item == null) {
                        cubit.onCreateMenu(context, name: name.text);
                      } else {
                        cubit.onUpdateMenu(
                          context,
                          id: widget.item?.id ?? '',
                          name: name.text,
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

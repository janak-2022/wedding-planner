import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestMenusWidget extends StatelessWidget {
  const GuestMenusWidget({
    required this.menu,
    this.editable = true,
    this.deselectable = false,
  });

  final ValueNotifier<DropDown?> menu;
  final bool editable;
  final bool deselectable;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: context.read<MenuCubit>().items,
      builder: (context, items, _) {
        return ValueListenableBuilder(
          valueListenable: menu,
          builder: (context, snapshot, _) {
            return CustomFormDropdownButton2<DropDown>(
              hint: context.strings.menu,
              value: items.contains(snapshot) ? snapshot : null,
              hintIcon: SvgPicture.asset(AppIcons.icMenu),
              dropdownItems: items,
              onChanged: (value) {
                if (deselectable && menu.value == value) {
                  menu.value = null;
                } else {
                  menu.value = value;
                }
              },
              itemBuilder: (item, index) {
                return Row(
                  children: [
                    Text(item.name, style: context.textStyles.textStyle16),
                    Spacer(),

                    editable
                        ? InkWell(
                            child: SvgPicture.asset(
                              AppIcons.icEditDropdown,
                              width: 18,
                              height: 18,
                            ),
                            onTap: () {
                              _showMenuBottomSheetDialog(context, item: item);
                            },
                          )
                        : SizedBox.shrink(),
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
              bottomWidget: editable
                  ? AddTextButtonInfoWidget(
                      text: context.strings.addNewMenu,
                      tooltip: context.strings.infoGuestMenus,
                      onPressed: () => _showMenuBottomSheetDialog(context),
                    )
                  : null,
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
    final result = await showFixedHeightBottomSheetDialog<DropDown>(
      context,
      fixedHeight: 250,
      child: _MenuCreateWidget(item: item),
    );

    if (result != null) {
      menu.value = result;
    }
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
                      ? context.strings.editMenu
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
                  textInputAction: TextInputAction.done,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) => context.validator.validateEmptyField(
                    value,
                    context.strings.erMenuNameEmpty,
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
                        cubit.onCreateMenu(context, name: name.text.trim());
                      } else {
                        cubit.onUpdateMenu(
                          context,
                          id: widget.item?.id ?? '',
                          name: name.text.trim(),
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

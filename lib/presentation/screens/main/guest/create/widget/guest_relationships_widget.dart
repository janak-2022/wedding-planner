import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestRelationshipsWidget extends StatelessWidget {
  const GuestRelationshipsWidget({
    required this.notifier,
    this.editable = true,
    this.deselectable = false,
  });

  final ValueNotifier<DropDown?> notifier;
  final bool editable;
  final bool deselectable;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: context.read<RelationshipCubit>().items,
      builder: (context, items, _) {
        return ValueListenableBuilder(
          valueListenable: notifier,
          builder: (context, snapshot, _) {
            return CustomFormDropdownButton2<DropDown>(
              hint: context.strings.relationship,
              value: items.contains(snapshot) ? snapshot : null,
              hintIcon: SvgPicture.asset(AppIcons.icUsers),
              dropdownItems: items,
              onChanged: (value) {
                if (deselectable && notifier.value == value) {
                  notifier.value = null;
                } else {
                  notifier.value = value;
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
                              _showRelationshipBottomSheetDialog(
                                context,
                                item: item,
                              );
                            },
                          )
                        : SizedBox.shrink(),
                  ],
                );
              },
              selectedItemBuilder: (item, index) {
                return Row(
                  children: [
                    SvgPicture.asset(AppIcons.icUsers),
                    const SizedBox(width: 10),
                    Text(item.name, style: context.textStyles.textStyle16),
                  ],
                );
              },
              bottomWidget: editable
                  ? AddTextButtonInfoWidget(
                      text: context.strings.addNewRelationship,
                      tooltip: context.strings.infoGuestRelationships,
                      onPressed: () =>
                          _showRelationshipBottomSheetDialog(context),
                    )
                  : null,
            );
          },
        );
      },
    );
  }

  Future<void> _showRelationshipBottomSheetDialog(
    BuildContext context, {
    DropDown? item,
  }) async {
    final result = await showFixedHeightBottomSheetDialog<DropDown>(
      context,
      fixedHeight: 250,
      child: _RelationshipCreateWidget(item: item),
    );

    if (result != null) {
      notifier.value = result;
    }
  }
}

class _RelationshipCreateWidget extends StatefulWidget {
  const _RelationshipCreateWidget({this.item});

  final DropDown? item;

  @override
  State<_RelationshipCreateWidget> createState() =>
      _RelationshipCreateWidgetState();
}

class _RelationshipCreateWidgetState extends State<_RelationshipCreateWidget> {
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
    final cubit = context.read<RelationshipCubit>();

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
                      ? context.strings.editRelationship
                      : context.strings.addNewRelationship,
                  style: context.textStyles.textStyle22.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 16),
                InputTextWidget(
                  controller: name,
                  hintText: context.strings.enterRelationship,
                  prefixIcon: SvgPicture.asset(AppIcons.icUsers),
                  enabled: !snapshot,
                  textInputAction: TextInputAction.done,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) => context.validator.validateEmptyField(
                    value,
                    context.strings.erRelationshipNameEmpty,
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
                        cubit.onCreateRelationship(
                          context,
                          name: name.text.trim(),
                        );
                      } else {
                        cubit.onUpdateRelationship(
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

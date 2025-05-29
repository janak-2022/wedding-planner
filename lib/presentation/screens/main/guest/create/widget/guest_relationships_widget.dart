import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestRelationshipsWidget extends StatelessWidget {
  const GuestRelationshipsWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return ValueListenableBuilder(
      valueListenable: context.read<RelationshipCubit>().items,
      builder: (context, items, _) {
        return ValueListenableBuilder(
          valueListenable: cubit.relation,
          builder: (context, snapshot, _) {
            return CustomDropdownButton2<DropDown>(
              hint: context.strings.relationship,
              value: snapshot,
              hintIcon: SvgPicture.asset(AppIcons.icUsers),
              dropdownItems: items,
              onChanged: (value) => cubit.relation.value = value,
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
                        _showRelationshipBottomSheetDialog(context, item: item);
                      },
                    ),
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
              bottomWidget: BlueAddTextButtonInfoWidget(
                text: context.strings.addNewRelationship,
                onPressed: () => _showRelationshipBottomSheetDialog(context),
              ),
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
    await showBottomSheetDialog<DropDown>(
      context,
      initialChildSize: 0.6,
      child: _RelationshipCreateWidget(item: item),
    );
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
                      ? context.strings.updateRelationship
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
                  autoFocus: true,
                  textInputAction: TextInputAction.done,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) => context.validator.validateEmptyField(
                    value,
                    context.strings.erRelationshipNameEmpty,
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
                        cubit.onCreateRelationship(context, name: name.text);
                      } else {
                        cubit.onUpdateRelationship(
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

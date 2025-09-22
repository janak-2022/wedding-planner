import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestAccommodationsWidget extends StatelessWidget {
  const GuestAccommodationsWidget({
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
      valueListenable: context.read<AccommodationCubit>().items,
      builder: (context, items, _) {
        return ValueListenableBuilder(
          valueListenable: notifier,
          builder: (context, snapshot, _) {
            return CustomFormDropdownButton2<DropDown>(
              hint: context.strings.accommodation,
              hintIcon: SvgPicture.asset(AppIcons.icUsers),
              value: items.contains(snapshot) ? snapshot : null,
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
                                _showAccommodationDialog(context, item: item);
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
                    SvgPicture.asset(AppIcons.icUsers),
                    const SizedBox(width: 10),
                    Text(item.name, style: context.textStyles.textStyle16),
                    Spacer(),
                    Text(
                      context.strings.outOf.format([item.allocated, item.capacity]),
                      style: context.textStyles.textStyle16,
                    ),
                    SizedBox(width: 10),
                  ],
                );
              },
              bottomWidget: editable
                  ? AddTextButtonInfoWidget(
                      text: context.strings.addNewAccommodation,
                      tooltip: context.strings.infoGuestAccommodations,
                      onPressed: () => _showAccommodationDialog(context),
                    )
                  : null,
            );
          },
        );
      },
    );
  }

  Future<void> _showAccommodationDialog(
    BuildContext context, {
    DropDown? item,
  }) async {
    final result = await showFixedHeightBottomSheetDialog<DropDown>(
      context,
      fixedHeight: 320,
      child: _AccommodationCreateWidget(item: item),
    );

    if (result != null) {
      notifier.value = result;
    }
  }
}

class _AccommodationCreateWidget extends StatefulWidget {
  const _AccommodationCreateWidget({this.item});

  final DropDown? item;

  @override
  State<_AccommodationCreateWidget> createState() => _AccommodationCreateWidgetState();
}

class _AccommodationCreateWidgetState extends State<_AccommodationCreateWidget> {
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
    final cubit = context.read<AccommodationCubit>();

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
                      ? context.strings.editAccommodation
                      : context.strings.addNewAccommodation,
                  style: context.textStyles.textStyle22.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 16),
                InputTextWidget(
                  controller: name,
                  hintText: context.strings.enterHotelName,
                  prefixIcon: SvgPicture.asset(AppIcons.icUsers),
                  enabled: !snapshot,
                  textInputAction: TextInputAction.next,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) => context.validator.validateEmptyField(
                    value,
                    context.strings.erHotelNameEmpty,
                  ),
                ),
                SizedBox(height: 16),
                InputTextWidget(
                  controller: capacity,
                  hintText: context.strings.enterHotelCapacity,
                  prefixIcon: SvgPicture.asset(AppIcons.icCapacity),
                  enabled: !snapshot,
                  textInputAction: TextInputAction.done,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) => context.validator.validateEmptyField(
                    value,
                    context.strings.erHotelCapacityEmpty,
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
                        cubit.onCreateAccommodation(
                          context,
                          name: name.text.trim(),
                          capacity: capacity.text,
                        );
                      } else {
                        cubit.onUpdateAccommodation(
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

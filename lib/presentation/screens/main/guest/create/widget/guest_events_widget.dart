import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestEventWidget extends StatelessWidget {
  const GuestEventWidget({required this.event});

  final ValueNotifier<DropDown?> event;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: context.read<EventCubit>().items,
      builder: (context, items, _) {
        return ValueListenableBuilder(
          valueListenable: event,
          builder: (context, snapshot, _) {
            return CustomFormDropdownButton2<DropDown>(
              hint: context.strings.additionalEvent,
              value: items.contains(snapshot) ? snapshot : null,
              hintIcon: SvgPicture.asset(AppIcons.icEvent),
              dropdownItems: items,
              onChanged: (value) => event.value = value,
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
                        _showEventBottomSheetDialog(context, item: item);
                      },
                    ),
                  ],
                );
              },
              selectedItemBuilder: (item, index) {
                return Row(
                  children: [
                    SvgPicture.asset(AppIcons.icEvent),
                    const SizedBox(width: 10),
                    Text(item.name, style: context.textStyles.textStyle16),
                  ],
                );
              },
              bottomWidget: AddTextButtonInfoWidget(
                text: context.strings.addNewEvent,
                onPressed: () => _showEventBottomSheetDialog(context),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _showEventBottomSheetDialog(
    BuildContext context, {
    DropDown? item,
  }) async {
    final result = await showFixedHeightBottomSheetDialog<DropDown>(
      context,
      fixedHeight: 250,
      child: _EventCreateWidget(item: item),
    );

    if (result != null) {
      event.value = result;
    }
  }
}

class _EventCreateWidget extends StatefulWidget {
  const _EventCreateWidget({this.item});

  final DropDown? item;

  @override
  State<_EventCreateWidget> createState() => _EventCreateWidgetState();
}

class _EventCreateWidgetState extends State<_EventCreateWidget> {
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
    final cubit = context.read<EventCubit>();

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
                  widget.item != null ? context.strings.editEvent : context.strings.addNewEvent,
                  style: context.textStyles.textStyle22.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 16),
                InputTextWidget(
                  controller: name,
                  hintText: context.strings.enterEventName,
                  prefixIcon: SvgPicture.asset(AppIcons.icEvent),
                  enabled: !snapshot,
                  textInputAction: TextInputAction.done,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) => context.validator.validateEmptyField(
                    value,
                    context.strings.erEventNameEmpty,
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
                        cubit.onCreateEvent(context, name: name.text.trim());
                      } else {
                        cubit.onUpdateEvent(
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

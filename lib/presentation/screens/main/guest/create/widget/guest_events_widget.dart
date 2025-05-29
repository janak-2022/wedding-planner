import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestEventWidget extends StatelessWidget {
  const GuestEventWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return ValueListenableBuilder(
      valueListenable: context.read<EventCubit>().items,
      builder: (context, items, _) {
        return ValueListenableBuilder(
          valueListenable: cubit.event,
          builder: (context, snapshot, _) {
            return CustomDropdownButton2<DropDown>(
              hint: context.strings.additionalEvent,
              value: snapshot,
              hintIcon: SvgPicture.asset(AppIcons.icEvent),
              dropdownItems: items,
              onChanged: (value) => cubit.event.value = value,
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
              bottomWidget: BlueAddTextButtonInfoWidget(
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
    await showBottomSheetDialog<DropDown>(
      context,
      initialChildSize: 0.6,
      child: _EventCreateWidget(item: item),
    );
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
                  widget.item != null
                      ? context.strings.updateEvent
                      : context.strings.addNewEvent,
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
                  autoFocus: true,
                  textInputAction: TextInputAction.done,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) => context.validator.validateEmptyField(
                    value,
                    context.strings.erEventNameEmpty,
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
                        cubit.onCreateEvent(context, name: name.text);
                      } else {
                        cubit.onUpdateEvent(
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

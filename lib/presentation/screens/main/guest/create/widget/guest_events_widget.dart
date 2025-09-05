import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestEventsWidget extends StatelessWidget {
  const GuestEventsWidget({super.key, required this.events});

  final ValueNotifier<List<Timetable>> events;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: events,
      builder: (context, snapshot, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  context.strings.events,
                  style: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 4),
                InfoIconWidget(
                  size: 18,
                  tooltip: context.strings.infoGuestEvents,
                ),
              ],
            ),
            SizedBox(height: 6),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              crossAxisAlignment: WrapCrossAlignment.center,
              children:
                  List.generate(snapshot.length, (index) {
                    final event = snapshot[index];

                    return _EventChip(
                      label: event.name,
                      borderColor: Theme.of(context).primaryColor,
                      foregroundColor: Theme.of(context).primaryColorDark,
                      onRemove: () {
                        events.value = [...snapshot]..removeAt(index);
                      },
                    );
                  })..add(
                    _EventsDropDownWidget(
                      borderColor: Theme.of(context).primaryColor,
                      foregroundColor: Theme.of(context).primaryColorDark,
                      onSelect: (value) {
                        if (value != null) {
                          final index = events.value.indexWhere(
                            (e) => e.id == value.id,
                          );
                          if (index == -1) {
                            events.value = [...snapshot, value];
                          } else {
                            events.value = [...snapshot]..[index] = value;
                          }
                        }
                      },
                    ),
                  ),
            ),
          ],
        );
      },
    );
  }
}

class _EventChip extends StatelessWidget {
  const _EventChip({
    required this.label,
    this.onRemove,
    this.borderColor,
    this.foregroundColor,
  });

  final String label;
  final VoidCallback? onRemove;
  final Color? borderColor;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          width: 1.2,
          color: borderColor ?? Theme.of(context).primaryColor,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(width: 8),
          Text(
            label,
            style: context.textStyles.textStyle14.copyWith(
              fontWeight: FontWeight.w600,
              color: foregroundColor ?? Theme.of(context).primaryColor,
            ),
          ),
          IconButton(
            icon: Icon(Icons.cancel),
            style: IconButton.styleFrom(
              iconSize: 20,
              backgroundColor: Colors.transparent,
              foregroundColor:
                  foregroundColor ?? Theme.of(context).primaryColor,
              padding: EdgeInsets.symmetric(vertical: 4, horizontal: 6),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: onRemove,
          ),
        ],
      ),
    );
  }
}

class _EventsDropDownWidget extends StatelessWidget {
  const _EventsDropDownWidget({
    this.borderColor,
    this.foregroundColor,
    required this.onSelect,
  });

  final Color? borderColor;
  final Color? foregroundColor;
  final void Function(Timetable? value) onSelect;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: context.read<EventCubit>().items,
      builder: (context, snapshot, _) {
        return CustomDropdownButton2<Timetable>(
          hint: '',
          value: null,
          dropdownItems: snapshot,
          onChanged: (value) => onSelect.call(value),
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
                  onTap: () => _onOpenEventDetails(context, item: item),
                ),
              ],
            );
          },
          bottomWidget: AddTextButtonInfoWidget(
            text: context.strings.addNewEvent,
            tooltip: context.strings.infoGuestEvents,
            onPressed: () => _onOpenEventDetails(context),
          ),
          customButton: _AddEventButton(
            borderColor: borderColor,
            foregroundColor: foregroundColor,
          ),
        );
      },
    );
  }

  Future<void> _onOpenEventDetails(
    BuildContext context, {
    Timetable? item,
  }) async {
    final result = await CreateTimetableRoute(
      $extra: item,
    ).push<Timetable>(context);

    if (result != null) {
      onSelect.call(result);
    }
  }
}

class _AddEventButton extends StatelessWidget {
  const _AddEventButton({this.borderColor, this.foregroundColor});

  final Color? borderColor;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: DottedBorder(
        options: RoundedRectDottedBorderOptions(
          radius: Radius.circular(26),
          strokeWidth: 1.5,
          color: borderColor ?? Theme.of(context).primaryColor,
          dashPattern: [3, 3],
          padding: EdgeInsets.symmetric(vertical: 4, horizontal: 6),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(width: 8),
            Text(
              context.strings.addEvent,
              style: context.textStyles.textStyle14.copyWith(
                fontWeight: FontWeight.w600,
                color: foregroundColor ?? Theme.of(context).primaryColorDark,
              ),
            ),
            SizedBox(width: 8),
            Icon(
              Icons.add_circle,
              size: 20,
              color: foregroundColor ?? Theme.of(context).primaryColorDark,
            ),
          ],
        ),
      ),
    );
  }
}

/*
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
*/

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class TagsWidget extends StatelessWidget {
  const TagsWidget({super.key, required this.tags, this.info = ''});

  final String info;
  final ValueNotifier<List<DropDown>> tags;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: tags,
      builder: (context, snapshot, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  context.strings.tags,
                  style: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 4),
                InfoIconWidget(size: 18, tooltip: info),
              ],
            ),
            SizedBox(height: 6),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              crossAxisAlignment: WrapCrossAlignment.center,
              children:
                  List.generate(snapshot.length, (index) {
                    final tag = snapshot[index];
                    return _TagChip(
                      label: tag.name,
                      borderColor: Theme.of(context).primaryColor,
                      foregroundColor: Theme.of(context).primaryColorDark,
                      onRemove: () {
                        tags.value = [...snapshot]..removeAt(index);
                      },
                    );
                  })..add(
                    _TagsDropDownWidget(
                      borderColor: Theme.of(context).primaryColor,
                      foregroundColor: Theme.of(context).primaryColorDark,
                      onSelect: (value) {
                        if (value != null) {
                          final index = tags.value.indexWhere(
                            (e) => e.id == value.id,
                          );
                          if (index == -1) {
                            tags.value = [...snapshot, value];
                          } else {
                            tags.value = [...snapshot]..[index] = value;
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

class _TagChip extends StatelessWidget {
  const _TagChip({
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

class _TagsDropDownWidget extends StatelessWidget {
  const _TagsDropDownWidget({
    this.borderColor,
    this.foregroundColor,
    required this.onSelect,
  });

  final Color? borderColor;
  final Color? foregroundColor;
  final void Function(DropDown? value) onSelect;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: context.read<TagCubit>().items,
      builder: (context, snapshot, _) {
        return CustomDropdownButton2<DropDown>(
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
                  onTap: () {
                    _showTagBottomSheetDialog(context, item: item);
                  },
                ),
              ],
            );
          },
          bottomWidget: AddTextButtonInfoWidget(
            text: context.strings.addNewTag,
            tooltip: context.strings.infoGuestTags,
            onPressed: () => _showTagBottomSheetDialog(context),
          ),
          customButton: _AddTagButton(
            borderColor: borderColor,
            foregroundColor: foregroundColor,
          ),
        );
      },
    );
  }

  Future<void> _showTagBottomSheetDialog(
    BuildContext context, {
    DropDown? item,
  }) async {
    final result = await showFixedHeightBottomSheetDialog<DropDown>(
      context,
      fixedHeight: 250,
      child: _TagCreateWidget(item: item),
    );

    if (result != null) {
      onSelect.call(result);
    }
  }
}

class _AddTagButton extends StatelessWidget {
  const _AddTagButton({this.borderColor, this.foregroundColor});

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
              context.strings.addTag,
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

class _TagCreateWidget extends StatefulWidget {
  const _TagCreateWidget({this.item});

  final DropDown? item;

  @override
  State<_TagCreateWidget> createState() => _TagCreateWidgetState();
}

class _TagCreateWidgetState extends State<_TagCreateWidget> {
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
    final cubit = context.read<TagCubit>();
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
                      ? context.strings.editTag
                      : context.strings.addNewTag,
                  style: context.textStyles.textStyle22.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 16),
                InputTextWidget(
                  controller: name,
                  hintText: context.strings.enterTagName,
                  enabled: !snapshot,
                  textInputAction: TextInputAction.done,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) => context.validator.validateEmptyField(
                    value,
                    context.strings.erTagNameEmpty,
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
                        cubit.onCreateTag(context, name: name.text.trim());
                      } else {
                        cubit.onUpdateTag(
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

class TagsBuilderWidget extends StatelessWidget {
  const TagsBuilderWidget({
    super.key,
    this.borderColor,
    this.selected = const [],
    required this.onTap,
  });

  final Color? borderColor;
  final List<DropDown> selected;
  final void Function(DropDown value) onTap;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: context.read<TagCubit>().items,
      builder: (context, snapshot, _) {
        return Wrap(
          spacing: 10,
          runSpacing: 10,
          children: List.generate(snapshot.length, (index) {
            return InkWell(
              key: ValueKey(index),
              splashColor: Colors.transparent,
              onTap: () => onTap.call(snapshot[index]),
              child: Container(
                decoration: BoxDecoration(
                  color: selected.contains(snapshot[index])
                      ? Theme.of(context).primaryColor.getColorShade(4)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(
                    width: 1.2,
                    color:
                        borderColor ??
                        Theme.of(context).primaryColor.getColorShade(4),
                  ),
                ),
                padding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
                child: Text(
                  snapshot[index].name,
                  style: context.textStyles.textStyle14.copyWith(
                    fontWeight: FontWeight.w600,
                    color: selected.contains(snapshot[index])
                        ? Colors.white
                        : Theme.of(context).primaryColor,
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}

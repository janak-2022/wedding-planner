import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class ItemSelectionBottomSheetWidget extends StatefulWidget {
  const ItemSelectionBottomSheetWidget({
    super.key,
    required this.icon,
    required this.items,
    required this.error,
    this.showCapacity = false,
    this.validate,
  });

  final String icon;
  final String error;
  final bool showCapacity;
  final List<DropDown> items;
  final bool Function(DropDown item)? validate;

  @override
  State<ItemSelectionBottomSheetWidget> createState() => _ItemSelectionBottomSheetWidgetState();
}

class _ItemSelectionBottomSheetWidgetState extends State<ItemSelectionBottomSheetWidget> {
  final selector = ValueNotifier<DropDown?>(null);
  final controller = TextEditingController();
  final items = ValueNotifier<List<DropDown>>([]);

  @override
  void initState() {
    super.initState();
    items.value = [...widget.items];
  }

  void _onSearchItems(String search) {
    if (search.isEmpty) {
      items.value = [...widget.items];
    } else {
      this.items.value = widget.items.where((e) {
        return e.name.toLowerCase().contains(search.toLowerCase());
      }).toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 16),
          _TitleWidget(),
          SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: InputTextWidget(
              controller: controller,
              hintText: context.strings.search,
              prefixIcon: Icon(Icons.search_rounded, color: AppColors.cTextLight),
              suffixIcon: ValueListenableBuilder(
                valueListenable: controller,
                builder: (context, snapshot, _) {
                  if (snapshot.text.isEmpty) {
                    return SizedBox.shrink();
                  }
                  return IconButton(
                    icon: Icon(Icons.close_rounded, color: AppColors.cTextLight),
                    style: IconButton.styleFrom(
                      iconSize: 26,
                      padding: EdgeInsets.symmetric(vertical: 6, horizontal: 6),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () {
                      controller.clear();
                      _onSearchItems('');
                    },
                  );
                },
              ),
              onChanged: (value) => _onSearchItems(value),
            ),
          ),
          SizedBox(height: 16),
          Expanded(
            child: ValueListenableBuilder(
              valueListenable: items,
              builder: (context, snapshot, _) {
                return _ContentWidget(
                  icon: widget.icon,
                  items: snapshot,
                  selector: selector,
                  showCapacity: widget.showCapacity,
                );
              },
            ),
          ),
          SizedBox(height: 20),
          _ButtonsWidget(
            onMove: () {
              if (selector.value != null) {
                if (widget.validate?.call(selector.value!) ?? true) {
                  context.pop(selector.value);
                }
              } else {
                widget.error.showToast();
              }
            },
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _TitleWidget extends StatelessWidget {
  const _TitleWidget();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(width: 20),
        Text(
          context.strings.moveTo,
          style: context.textStyles.textStyle22.copyWith(fontWeight: FontWeight.w700),
        ),
        Spacer(),
        IconButton(
          icon: Icon(Icons.close_rounded, color: AppColors.cTextLight),
          style: IconButton.styleFrom(
            iconSize: 26,
            padding: EdgeInsets.symmetric(vertical: 6, horizontal: 6),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          onPressed: () => context.pop(),
        ),
        SizedBox(width: 10),
      ],
    );
  }
}

class _ContentWidget extends StatelessWidget {
  const _ContentWidget({
    required this.icon,
    required this.items,
    required this.selector,
    this.showCapacity = false,
  });

  final String icon;
  final List<DropDown> items;
  final ValueNotifier<DropDown?> selector;
  final bool showCapacity;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: selector,
      builder: (context, snapshot, _) {
        return ListView.separated(
          itemCount: items.length,
          separatorBuilder: (_, _) => SizedBox(height: 10),
          padding: EdgeInsets.symmetric(horizontal: 20),
          itemBuilder: (context, index) {
            return _StatusItemWidget(
              icon: icon,
              item: items[index],
              showCapacity: showCapacity,
              checked: items[index].id == snapshot?.id,
              onTap: () => selector.value = items[index],
            );
          },
        );
      },
    );
  }
}

class _StatusItemWidget extends StatelessWidget {
  const _StatusItemWidget({
    required this.icon,
    required this.item,
    this.checked = false,
    this.showCapacity = false,
    required this.onTap,
  });

  final String icon;
  final DropDown item;
  final bool checked;
  final bool showCapacity;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor: AppColors.cTextDark,
        tapTargetSize: MaterialTapTargetSize.padded,
        alignment: Alignment.centerLeft,
        iconSize: 22,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: checked ? Theme.of(context).primaryColor : AppColors.cDivider),
          borderRadius: BorderRadius.circular(10),
        ),
        textStyle: context.textStyles.textStyle16.copyWith(fontWeight: FontWeight.w600),
        padding: EdgeInsets.symmetric(vertical: 14, horizontal: 14),
      ),
      child: Row(
        children: [
          SvgPicture.asset(icon),
          SizedBox(width: 8),
          Text(item.name),
          Spacer(),
          showCapacity
              ? Text('(${item.allocated}/${item.capacity})', style: context.textStyles.textStyle16)
              : SizedBox(),
          SizedBox(width: 20),
          Icon(
            Icons.radio_button_checked_rounded,
            color: checked ? Theme.of(context).primaryColor : Colors.transparent,
          ),
        ],
      ),
    );
  }
}

class _ButtonsWidget extends StatelessWidget {
  const _ButtonsWidget({required this.onMove});

  final VoidCallback onMove;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 20),
        Expanded(
          child: ButtonWidget.outline(
            text: context.strings.cancel,
            autoResize: false,
            onPressed: () => context.pop(),
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: ButtonWidget.elevated(
            text: context.strings.move,
            autoResize: false,
            onPressed: onMove,
          ),
        ),
        SizedBox(width: 20),
      ],
    );
  }
}

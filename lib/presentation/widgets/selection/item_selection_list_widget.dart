import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class ItemSelectionListWidget extends StatefulWidget {
  const ItemSelectionListWidget({
    super.key,
    this.value,
    required this.items,
    required this.onChanged,
  });

  final String? value;
  final List<String> items;
  final void Function(String value, int index) onChanged;

  @override
  State<ItemSelectionListWidget> createState() =>
      _ItemSelectionListWidgetState();
}

class _ItemSelectionListWidgetState extends State<ItemSelectionListWidget> {
  final selected = ValueNotifier<String?>(null);

  @override
  void initState() {
    super.initState();
    selected.value = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: selected,
      builder: (context, snapshot, _) {
        return ListView.separated(
          itemCount: widget.items.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final year = widget.items[index];
            return Container(
              decoration: BoxDecoration(
                color:
                    snapshot == widget.items[index]
                        ? Theme.of(context).primaryColor.withValues(alpha: 0.1)
                        : Colors.white,
                border: Border.all(
                  color:
                      snapshot == widget.items[index]
                          ? Theme.of(context).primaryColor
                          : AppColors.cDivider,
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: ListTile(
                splashColor: Colors.transparent,
                contentPadding: const EdgeInsets.only(left: 16, right: 10),
                title: Text(year.toString()),
                titleTextStyle: context.textStyles.textStyle16.copyWith(
                  fontWeight: FontWeight.w500,
                ),
                iconColor: Theme.of(context).primaryColor,
                trailing:
                    snapshot == widget.items[index]
                        ? Icon(Icons.radio_button_checked_rounded)
                        : null,
                onTap: () {
                  selected.value = widget.items[index];
                  widget.onChanged.call(widget.items[index], index);
                },
              ),
            );
          },
        );
      },
    );
  }
}

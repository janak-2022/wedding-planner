import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class LabelSectionWidget extends StatefulWidget {
  const LabelSectionWidget({
    super.key,
    required this.title,
    required this.child,
    this.foreground,
    this.background = Colors.transparent,
    this.expanded = false,
    this.autoWidth = false,
  });

  final String Function(bool value) title;
  final Widget child;
  final Color? foreground;
  final Color background;
  final bool expanded;
  final bool autoWidth;

  @override
  State<LabelSectionWidget> createState() => _LabelSectionWidgetState();
}

class _LabelSectionWidgetState extends State<LabelSectionWidget> {
  final expanded = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    expanded.value = widget.expanded;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: expanded,
      builder: (context, snapshot, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextButton(
              onPressed: () => expanded.value = !snapshot,
              style: TextButton.styleFrom(
                backgroundColor: widget.background,
                foregroundColor:
                    widget.foreground ?? Theme.of(context).primaryColorDark,
                textStyle: context.textStyles.textStyle16.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                iconSize: 26,
                padding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(width: 4),
                  Text(widget.title.call(snapshot)),
                  widget.autoWidth ? SizedBox(width: 10) : Spacer(),
                  Icon(
                    snapshot
                        ? Icons.expand_less_rounded
                        : Icons.expand_more_rounded,
                    size: 26,
                  ),
                ],
              ),
            ),
            snapshot ? widget.child : SizedBox.shrink(),
          ],
        );
      },
    );
  }
}

import 'package:flutter/material.dart';

class CollapsibleWidget extends StatefulWidget {
  const CollapsibleWidget({
    super.key,
    required this.title,
    required this.content,
    this.initiallyExpanded = false,
  });

  final Widget Function(bool snapshot) title;
  final Widget content;
  final bool initiallyExpanded;

  @override
  State<CollapsibleWidget> createState() => _CollapsibleSectionWidgetState();
}

class _CollapsibleSectionWidgetState extends State<CollapsibleWidget> {
  late ValueNotifier<bool> _isExpanded;

  @override
  void initState() {
    super.initState();
    _isExpanded = ValueNotifier<bool>(widget.initiallyExpanded);
  }

  @override
  void dispose() {
    _isExpanded.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: _isExpanded,
      builder: (context, snapshot, _) {
        return Column(
          children: [
            InkWell(
              onTap: () => _isExpanded.value = !snapshot,
              splashColor: Colors.transparent,
              child: widget.title(snapshot),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 100),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child:
                  snapshot
                      ? Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: widget.content,
                      )
                      : const SizedBox.shrink(),
            ),
          ],
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:showcaseview/showcaseview.dart';

typedef ShowCaseBuilder = Widget Function(BuildContext context, ShowCaseController controller);

class ShowCaseWrapper extends StatefulWidget {
  const ShowCaseWrapper({super.key, required this.steps, required this.builder});

  final List<GlobalKey> steps;
  final ShowCaseBuilder builder;

  @override
  State<ShowCaseWrapper> createState() => _ShowCaseWrapperState();
}

class _ShowCaseWrapperState extends State<ShowCaseWrapper> {
  late ShowCaseController _controller;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.start();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext _) {
    return ShowCaseWidget(
      builder: (context) {
        _controller = ShowCaseController(steps: widget.steps, context: context);
        return widget.builder(context, _controller);
      },
    );
  }
}

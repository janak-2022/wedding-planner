import 'package:flutter/material.dart';

abstract class BaseTabContainerWidget extends StatefulWidget {
  const BaseTabContainerWidget({super.key});

  @override
  State<BaseTabContainerWidget> createState() => _BaseTabContainerWidgetState();

  Widget build(BuildContext context);
}

class _BaseTabContainerWidgetState extends State<BaseTabContainerWidget>
    with AutomaticKeepAliveClientMixin<BaseTabContainerWidget> {
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.build(context);
  }

  @override
  bool get wantKeepAlive => true;
}

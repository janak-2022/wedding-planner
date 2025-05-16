import 'package:perfect_wedding_planner/index.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScaffoldWidget extends StatelessWidget {
  const ScaffoldWidget({
    required this.body,
    super.key,
    this.appBar,
    this.backgroundColor,
    this.safeArea = true,
    this.bottomNavigationBar,
    this.resizeToAvoidBottomInset = true,
    this.extendBodyBehindAppBar = false,
  });

  final AppBarWidget? appBar;
  final Widget body;
  final Widget? bottomNavigationBar;
  final Color? backgroundColor;
  final bool safeArea;
  final bool resizeToAvoidBottomInset;
  final bool extendBodyBehindAppBar;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, result) {
          if (!didPop) {
            if (appBar?.onBack != null) {
              appBar?.onBack!();
            } else {
              context.pop();
            }
          }
        },
        child: Scaffold(
          backgroundColor: backgroundColor,
          resizeToAvoidBottomInset: resizeToAvoidBottomInset,
          appBar: appBar,
          extendBodyBehindAppBar: extendBodyBehindAppBar,
          bottomNavigationBar: bottomNavigationBar,
          body: safeArea ? SafeArea(child: body) : body,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class ScaffoldWidget extends StatelessWidget {
  const ScaffoldWidget({
    required this.body,
    super.key,
    this.appBar,
    this.backgroundColor,
    this.drawer,
    this.safeArea = true,
    this.extendBody = false,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.resizeToAvoidBottomInset = true,
    this.extendBodyBehindAppBar = false,
    this.scaffoldKey,
  });

  final GlobalKey<ScaffoldState>? scaffoldKey;
  final AppBarWidget? appBar;
  final Widget body;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final Widget? drawer;
  final Color? backgroundColor;
  final bool safeArea;
  final bool extendBody;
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
          key: scaffoldKey,
          backgroundColor: backgroundColor,
          resizeToAvoidBottomInset: resizeToAvoidBottomInset,
          appBar: appBar,
          drawer: drawer,
          floatingActionButton: floatingActionButton,
          extendBodyBehindAppBar: extendBodyBehindAppBar,
          bottomNavigationBar: bottomNavigationBar,
          extendBody: extendBody,
          body: safeArea ? SafeArea(child: body) : body,
        ),
      ),
    );
  }
}

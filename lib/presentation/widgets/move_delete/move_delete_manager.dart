import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class MoveDeleteAlertManager {
  MoveDeleteAlertManager._privateConstructor();

  static final MoveDeleteAlertManager instance = MoveDeleteAlertManager._privateConstructor();

  PersistentBottomSheetController? _controller;

  PersistentBottomSheetController? showMoveDeleteDialog(
    BuildContext context, {
    String? moveButtonText,
    required void Function(String action) onActionSelected,
  }) {
    final scaffoldState = Routes().scaffoldKey.currentState;
    if (scaffoldState == null) return null;

    if (_controller != null) return _controller;

    Routes().isBottomNavVisible.value = false;

    _controller = scaffoldState.showBottomSheet(
      enableDrag: false,
      sheetAnimationStyle: AnimationStyle.noAnimation,
      (context) {
        return MoveDeleteContainerWidget(
          moveButtonText: moveButtonText,
          onActionSelected: (action) {
            onActionSelected(action);
          },
        );
      },
    );

    _controller?.closed.then((_) {
      _controller = null;
      Routes().isBottomNavVisible.value = true;
    });

    return _controller;
  }

  void close() {
    _controller?.close();
    _controller = null;
    Routes().isBottomNavVisible.value = true;
  }

  bool get isOpen => _controller != null;
}

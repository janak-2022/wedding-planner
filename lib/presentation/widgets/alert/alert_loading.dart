import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

Future<void> _showLoadingDialog(
  BuildContext c,
  Widget loading, {
  bool cancelable = true,
}) {
  return showDialog<void>(
    context: c,
    barrierDismissible: cancelable,
    builder: (BuildContext c) => loading,
  );
}

bool _isLoadingDialog = false;

class LoadingDialog extends Dialog {
  final BuildContext _context;

  const LoadingDialog(this._context, {Key? key}) : super(key: key);

  void show({bool cancelable = true}) {
    _isLoadingDialog = true;
    _showLoadingDialog(_context, this, cancelable: cancelable).then((_) {
      _isLoadingDialog = false;
    });
  }

  void hide() {
    if (_isLoadingDialog) {
      _context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: Center(
        child: SizedBox(
          width: 70,
          height: 70,
          child: Container(
            decoration: ShapeDecoration(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[LoadingWidget(size: ProgressSize.medium)],
            ),
          ),
        ),
      ),
    );
  }
}

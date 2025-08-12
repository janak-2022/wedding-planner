import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

Future<void> showAppIconsAlert(BuildContext context) async {
  await showFixedHeightBottomSheetDialog<void>(
    context,
    child: _AppIconsWidget(),
  );
}

class _AppIconsWidget extends StatefulWidget {
  const _AppIconsWidget();

  @override
  State<_AppIconsWidget> createState() => _AppIconsWidgetState();
}

class _AppIconsWidgetState extends State<_AppIconsWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            context.strings.changeAppIcon,
            style: context.textStyles.textStyle22.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 16),
          Spacer(),
          Row(
            children: [
              ButtonWidget.elevated(
                text: context.strings.save,
                autoResize: false,
                onPressed: () {},
              ),
            ],
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}

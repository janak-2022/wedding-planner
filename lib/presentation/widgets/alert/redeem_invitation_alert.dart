import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

Future<bool?> showRedeemInvitationAlert(BuildContext context) async {
  return await showBottomSheetDialog(
    context,
    child: _RedeemInvitationWidget(),
    isScrollControlled: false,
    isDraggable: false,
  );
}

class _RedeemInvitationWidget extends StatefulWidget {
  const _RedeemInvitationWidget();

  @override
  State<_RedeemInvitationWidget> createState() =>
      _RedeemInvitationWidgetState();
}

class _RedeemInvitationWidgetState extends State<_RedeemInvitationWidget> {
  final code = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 30),
            SvgPicture.asset(
              AppIcons.icRedeemInvitationHeader,
              width: 100,
              height: 100,
            ),
            Text(
              context.strings.redeemInvitation,
              style: context.textStyles.textStyle24.copyWith(
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10),
            Text(
              context.strings.redeemInvitationMessage,
              style: context.textStyles.textStyle14.copyWith(
                color: AppColors.cTextLight,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            PinInputWidget(
              filled: true,
              showFieldAsBox: true,
              fieldWidth: 46,
              numberOfFields: 6,
              alignment: Alignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              margin: EdgeInsets.only(right: 10),
              hasCustomInputDecoration: true,
              decoration: InputDecoration(
                counterText: "",
              ).applyDefaults(Theme.of(context).inputDecorationTheme),
              textStyle: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w500,
              ),
              handleControllers: (controllers) {
                code.text = controllers.map((c) => c?.text ?? '').join();
              },
            ),
            SizedBox(height: 40),
            ButtonWidget.elevated(
              text: context.strings.redeemInvitation,
              autoResize: false,
              onPressed: () {},
            ),
            SizedBox(height: 20),
            Text(
              context.strings.redeemInvitationTimer,
              style: context.textStyles.textStyle12.copyWith(
                color: AppColors.cTextLight,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

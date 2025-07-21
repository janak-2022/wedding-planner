import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';

Future<bool?> showInviteCollaboratorAlert(BuildContext context) async {
  return await showDialog(
    context: context,
    builder: (context) => Dialog(
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.symmetric(horizontal: 30),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: _InviteCollaboratorAlertWidget(),
    ),
  );
}

class _InviteCollaboratorAlertWidget extends StatelessWidget {
  const _InviteCollaboratorAlertWidget();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: SvgPicture.asset(
                  AppIcons.icRedeemInvitationHeader,
                  width: 100,
                  height: 100,
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: IconButton(
                  icon: Icon(
                    Icons.close_rounded,
                    color: AppColors.cTextLight,
                  ),
                  style: IconButton.styleFrom(
                    iconSize: 26,
                    padding: EdgeInsets.symmetric(vertical: 6, horizontal: 6),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  onPressed: () => context.pop(),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  context.strings.inviteCollaborators,
                  style: context.textStyles.textStyle22.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10),
                Text(
                  context.strings.inviteCollaboratorsMessage,
                  style: context.textStyles.textStyle16.copyWith(
                    color: AppColors.cTextLight,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20),
                DottedBorder(
                  options: RoundedRectDottedBorderOptions(
                    radius: Radius.circular(10),
                    borderPadding: EdgeInsets.zero,
                    padding: EdgeInsets.zero,
                    strokeWidth: 1.5,
                    color: Theme.of(context).primaryColor,
                    dashPattern: [10, 5],
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        foregroundColor: Theme.of(context).primaryColorDark,
                        textStyle: context.textStyles.textStyle18,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        iconSize: 26,
                        tapTargetSize: MaterialTapTargetSize.padded,
                        padding: EdgeInsets.fromLTRB(20, 10, 14, 10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Heqnc12Tr'),
                          Spacer(),
                          Icon(Icons.copy_rounded),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                ButtonWidget.elevated(
                  text: context.strings.sendInvite,
                  onPressed: () {},
                ),
                SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(5, 2, 5, 4),
                      child: Text(
                        context.strings.orScanQrCode,
                        style: context.textStyles.textStyle10.copyWith(
                          color: AppColors.cTextLight,
                        ),
                      ),
                    ),
                    Expanded(child: Divider()),
                  ],
                ),
                SizedBox(height: 16),
                Center(
                  child: SizedBox(
                    width: 110,
                    height: 110,
                    child: PrettyQrView.data(data: 'YourDataHere'),
                  ),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

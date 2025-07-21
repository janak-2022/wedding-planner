import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class InviteCollaboratorScreen extends StatelessWidget {
  const InviteCollaboratorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.inviteCollaborators),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 30),
            SvgPicture.asset(
              AppImages.imgInviteCollaborator,
              width: 292,
              height: 292,
            ),
            const SizedBox(height: 40),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 80),
              child: Text(
                context.strings.addCollaboratorMessage,
                style: context.textStyles.textStyle14.copyWith(
                  color: AppColors.cTextLight,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomContainerWidget(
        child: ButtonWidget.elevated(
          text: context.strings.addCollaborator,
          onPressed: () {
            showInviteCollaboratorAlert(context);
          },
        ),
      ),
    );
  }
}
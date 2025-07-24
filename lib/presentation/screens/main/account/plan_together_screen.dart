import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class PlanTogetherScreen extends StatelessWidget {
  const PlanTogetherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.planTogether),
      backgroundColor: AppColors.cTabBackground,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            BuildMenuSection(
              items: [
                BuildMenuItem(
                  label: context.strings.inviteCollaborators,
                  icon: AppIcons.icInviteCollaborator,
                  onMenuTap: () {
                    context.strings.comingSoon.showToast();
                    // InviteCollaboratorRoute().push<void>(context);
                  },
                ),
                BuildMenuItem(
                  label: context.strings.redeemInvitations,
                  icon: AppIcons.icRedeemInvitation,
                  onMenuTap: () {
                    context.strings.comingSoon.showToast();
                    //showRedeemInvitationAlert(context);
                  },
                ),
                BuildMenuItem(
                  label: context.strings.myEarnings,
                  icon: AppIcons.icMyEarnings,
                  onMenuTap: () {
                    context.strings.comingSoon.showToast();
                    // EarningsRoute().push<void>(context);
                  },
                ),
              ],
            ),
            SizedBox(height: 16),
            PremiumContentWidget(
              icon: AppIcons.icBuyPremiumStar,
              message: context.strings.buyPremiumDescription,
              button: context.strings.pro,
              buttonPadding: EdgeInsets.symmetric(vertical: 4, horizontal: 30),
              onTap: () async {
                final result = await showBuyPremiumAlert(context);
                if(result == true){
                  context.strings.comingSoon.showToast();
                }
              },
            ),
            Spacer(),
            DrawerFooterWidget(),
          ],
        ),
      ),
    );
  }
}

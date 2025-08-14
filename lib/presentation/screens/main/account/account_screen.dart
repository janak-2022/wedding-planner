import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.myAccount),
      backgroundColor: AppColors.cTabBackground,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            BuildMenuSection(
              items: [
                BuildMenuItem(
                  label: context.strings.myProfile,
                  icon: AppIcons.icPersonMale,
                  onMenuTap: () {
                    ProfileRoute().push<void>(context);
                  },
                ),
                BuildMenuItem(
                  label: context.strings.mySubscriptionPlan,
                  icon: AppIcons.icSubscriptionPlan,
                  onMenuTap: () {
                    context.strings.comingSoon.showToast();
                  },
                ),
                BuildMenuItem(
                  label: context.strings.referralProgram,
                  icon: AppIcons.icReferralProgram,
                  onMenuTap: () {
                    ReferralProgramRoute().push<void>(context);
                  },
                ),
              ],
            ),
            SizedBox(height: 16),
            PremiumContentWidget(
              icon: AppIcons.icBuyPremium,
              message: context.strings.buyPremiumDescription,
              button: context.strings.pro,
              buttonPadding: EdgeInsets.symmetric(
                vertical: 4,
                horizontal: 30,
              ),
              onTap: () async {
                final result = await showBuyPremiumAlert(context);
                if(result == true){
                  SubscriptionRoute().push<void>(context);
                }
              },
            ),
            SizedBox(height: 16),
            BuildMenuSection(
              items: [
                BuildMenuItem(
                  label: context.strings.planTogether,
                  icon: AppIcons.icPlanTogether,
                  onMenuTap: () => PlanTogetherRoute().push<void>(context),
                ),
                BuildMenuItem(
                  label: context.strings.settingManagement,
                  icon: AppIcons.icSetting,
                  onMenuTap: () {
                    SettingsRoute().push<void>(context);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
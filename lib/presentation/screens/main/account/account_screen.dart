import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
            _BuildMenuSection(
              items: [
                _BuildMenuItem(
                  label: context.strings.myProfile,
                  icon: AppIcons.icPersonMale,
                  onMenuTap: () {
                    ProfileRoute().push<void>(context);
                  },
                ),
                _BuildMenuItem(
                  label: context.strings.mySubscriptionPlan,
                  icon: AppIcons.icSubscriptionPlan,
                  onMenuTap: () {},
                ),
                _BuildMenuItem(
                  label: context.strings.referralProgram,
                  icon: AppIcons.icReferralProgram,
                  onMenuTap: () {},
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
              onTap: () {},
            ),
            SizedBox(height: 16),
            _BuildMenuSection(
              items: [
                _BuildMenuItem(
                  label: context.strings.planTogether,
                  icon: AppIcons.icPlanTogether,
                  onMenuTap: () {},
                ),
                _BuildMenuItem(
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

class _BuildMenuSection extends StatelessWidget {
  const _BuildMenuSection({required this.items});

  final List<Widget> items;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child: Column(children: items),
    );
  }
}

class _BuildMenuItem extends StatelessWidget {
  const _BuildMenuItem({
    required this.label,
    required this.icon,
    this.onMenuTap,
  });

  final String label;
  final String icon;
  final VoidCallback? onMenuTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onMenuTap,
      dense: true,
      leading: SvgPicture.asset(icon),
      title: Text(
        label,
        style: context.textStyles.textStyle16.copyWith(
          color: AppColors.cTextLight,
        ),
      ),
      style: ListTileStyle.drawer,
      contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      trailing: Transform.rotate(
        angle: -math.pi / 1,
        child: Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 18,
          color: AppColors.cTextLight,
        ),
      ),
    );
  }
}

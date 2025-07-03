import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class DrawerMenuWidget extends StatelessWidget {
  const DrawerMenuWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
      ),
      backgroundColor: AppColors.cDrawerBackground,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 40),
          _BuildProfileSection(),
          const SizedBox(height: 16),
          Divider(),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                _BuildSection(
                  items: [
                    _BuildNavItem(
                      icon: AppIcons.icHomeInactive,
                      label: context.strings.home,
                    ),
                    _BuildNavItem(
                      icon: AppIcons.icChecklistInactive,
                      label: context.strings.checklist,
                    ),
                    _BuildNavItem(
                      icon: AppIcons.icGuestsInactive,
                      label: context.strings.guestList,
                    ),
                    _BuildNavItem(
                      icon: AppIcons.icBudgetInactive,
                      label: context.strings.budget,
                    ),
                    _BuildNavItem(
                      icon: AppIcons.icSupplierInactive,
                      label: context.strings.supplier,
                    ),
                    _BuildNavItem(
                      icon: AppIcons.icCountdown,
                      label: context.strings.countdown,
                      onTap: () {
                        CountdownRoute().push<void>(context);
                      },
                    ),
                    _BuildNavItem(
                      icon: AppIcons.icTimetable,
                      label: context.strings.timetable,
                      onTap: () {
                        TimetableRoute().push<void>(context);
                      },
                    ),
                    _BuildNavItem(
                      icon: AppIcons.icNote,
                      label: context.strings.notes,
                    ),
                    _BuildNavItem(
                      icon: AppIcons.icUsefulInformation,
                      label: context.strings.usefulInformation,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _BuildSection(
                  items: [
                    _BuildNavItem(
                      icon: AppIcons.icMyAccount,
                      label: context.strings.myAccount,
                    ),
                    _BuildNavItem(
                      icon: AppIcons.icPlanTogether,
                      label: context.strings.planTogether,
                    ),
                    _BuildNavItem(
                      icon: AppIcons.icSetting,
                      label: context.strings.settingManagement,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                _BuildPremiumBox(),
                const SizedBox(height: 16),
                _BuildFooter(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BuildProfileSection extends StatelessWidget {
  const _BuildProfileSection();

  @override
  Widget build(BuildContext context) {
    return ProfileBuilderWidget(
      builder: (context, data) {
        return Padding(
          padding: const EdgeInsets.only(top: 30, left: 16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: Theme.of(
                  context,
                ).primaryColor.withValues(alpha: 0.3),
                child: CachedNetworkImage(
                  imageUrl: data.avatar,
                  cacheManager: CachedNetworkImageProvider.defaultCacheManager,
                  fit: BoxFit.contain,
                  height: double.infinity,
                  width: double.infinity,
                  progressIndicatorBuilder: (context, url, downloadProgress) {
                    return Padding(
                      padding: const EdgeInsets.all(10),
                      child: SvgPicture.asset(
                        AppIcons.icUsers,
                        width: 24,
                        height: 24,
                      ),
                    );
                  },
                  errorWidget: (context, url, error) {
                    return Padding(
                      padding: const EdgeInsets.all(10),
                      child: SvgPicture.asset(
                        AppIcons.icUsers,
                        width: 24,
                        height: 24,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Text(
                data.name,
                style: context.textStyles.textStyle20.copyWith(
                  fontWeight: FontWeight.w600,
                  height: 1,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _BuildSection extends StatelessWidget {
  const _BuildSection({required this.items});

  final List<Widget> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 5,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(children: items),
    );
  }
}

class _BuildNavItem extends StatelessWidget {
  const _BuildNavItem({required this.icon, required this.label, this.onTap});

  final String icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SvgPicture.asset(icon),
      title: Text(
        label,
        style: context.textStyles.textStyle14.copyWith(
          color: AppColors.cTextLight,
        ),
      ),
      onTap: onTap,
      dense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
    );
  }
}

class _BuildPremiumBox extends StatelessWidget {
  const _BuildPremiumBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          SvgPicture.asset(AppIcons.icBuyPremium),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              context.strings.buyPremiumDescription,
              style: context.textStyles.textStyle12.copyWith(
                color: AppColors.cTextLight,
              ),
            ),
          ),
          const SizedBox(width: 8),
          ButtonWidget(
            text: context.strings.buy,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

class _BuildFooter extends StatelessWidget {
  const _BuildFooter();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(AppIcons.icDrawerAppLogo),
              const SizedBox(width: 8),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    '${context.strings.appName}',
                    textAlign: TextAlign.center,
                    style: context.textStyles.textStyle14.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        context.strings.madeWith,
                        style: context.textStyles.textStyle12,
                      ),
                      Icon(
                        Icons.favorite,
                        color: Theme.of(context).primaryColor,
                        size: 12,
                      ),
                      Text(
                        context.strings.inMunich,
                        style: context.textStyles.textStyle12,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Divider(),
          const SizedBox(height: 8),
          Text(
            context.strings.followPerfectWeddingPlannerOnSocialMedia,
            textAlign: TextAlign.center,
            style: context.textStyles.textStyle10.copyWith(
              fontWeight: FontWeight.w500,
              color: AppColors.cTextLight,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(AppIcons.icTiktok),
              const SizedBox(width: 16),
              SvgPicture.asset(AppIcons.icInstagram),
            ],
          ),

          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                onPressed: () {},
                child: Text(
                  context.strings.giveFeedback,
                  style: context.textStyles.textStyle10.copyWith(
                    color: Theme.of(context).primaryColor,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                ' • ',
                style: TextStyle(color: Theme.of(context).primaryColor),
              ),
              const SizedBox(width: 8),
              TextButton(
                onPressed: () {},
                child: Text(
                  context.strings.rateThisApp,
                  style: context.textStyles.textStyle10.copyWith(
                    color: Theme.of(context).primaryColor,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ],
      ),
    );
  }
}

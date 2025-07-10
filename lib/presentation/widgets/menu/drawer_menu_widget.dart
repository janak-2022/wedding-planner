import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class DrawerMenuWidget extends StatelessWidget {
  const DrawerMenuWidget(this.context, {super.key, required this.theme});

  final BuildContext context;
  final ThemeType theme;

  void _onThemeChanged(
    BuildContext context, {
    ThemeType theme = ThemeType.green,
  }) {
    context.read<ThemeCubit>().changeTheme(theme);
    Scaffold.of(context).closeDrawer();
  }

  void _onLoadPreviousTheme() {
    context.read<ThemeCubit>().changeTheme(theme);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.7,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      backgroundColor: AppColors.cDrawerBackground,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 56),
          _BuildProfileSection(),
          Divider(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              children: [
                _BuildSection(
                  items: [
                    _BuildNavItem(
                      label: context.strings.home,
                      icon: AppIcons.icHomeInactive,
                      activeIcon: AppIcons.icHomeActive,
                      selected: context.routeName == RoutesNames.home,
                      onMenuTap: () {
                        _onThemeChanged(context);
                        HomeRoute().go(context);
                      },
                    ),
                    _BuildNavItem(
                      label: context.strings.checklist,
                      icon: AppIcons.icChecklistInactive,
                      activeIcon: AppIcons.icChecklistActive,
                      selected: context.routeName == RoutesNames.checklist,
                      onMenuTap: () {
                        _onThemeChanged(context);
                        ChecklistRoute().go(context);
                      },
                    ),
                    _BuildNavItem(
                      label: context.strings.guestList,
                      icon: AppIcons.icGuestsInactive,
                      activeIcon: AppIcons.icGuestsActive,
                      selected: context.routeName == RoutesNames.guests,
                      onMenuTap: () {
                        _onThemeChanged(context, theme: ThemeType.blue);
                        GuestsRoute().go(context);
                      },
                    ),
                    _BuildNavItem(
                      label: context.strings.budget,
                      icon: AppIcons.icBudgetInactive,
                      activeIcon: AppIcons.icBudgetActive,
                      selected: context.routeName == RoutesNames.budget,
                      onMenuTap: () {
                        _onThemeChanged(context, theme: ThemeType.pink);
                        BudgetRoute().go(context);
                      },
                    ),
                    _BuildNavItem(
                      label: context.strings.supplier,
                      icon: AppIcons.icSupplierInactive,
                      activeIcon: AppIcons.icSupplierActive,
                      selected: context.routeName == RoutesNames.supplier,
                      onMenuTap: () {
                        _onThemeChanged(context, theme: ThemeType.orange);
                        SupplierRoute().go(context);
                      },
                    ),
                    _BuildNavItem(
                      label: context.strings.countdown,
                      icon: AppIcons.icCountdown,
                      activeIcon: AppIcons.icCountdown,
                      onMenuTap: () async {
                        _onThemeChanged(context);
                        await CountdownRoute().push<void>(context);
                        _onLoadPreviousTheme();
                      },
                    ),
                    _BuildNavItem(
                      label: context.strings.timetable,
                      icon: AppIcons.icTimetable,
                      activeIcon: AppIcons.icTimetable,
                      onMenuTap: () async {
                        _onThemeChanged(context);
                        await TimetablesRoute().push<void>(context);
                        _onLoadPreviousTheme();
                      },
                    ),
                    _BuildNavItem(
                      label: context.strings.notes,
                      icon: AppIcons.icNote,
                      activeIcon: AppIcons.icNote,
                      onMenuTap: () async {},
                    ),
                    _BuildNavItem(
                      label: context.strings.usefulInformation,
                      icon: AppIcons.icUsefulInformation,
                      activeIcon: AppIcons.icUsefulInformation,
                      onMenuTap: () async {},
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _BuildSection(
                  items: [
                    _BuildNavItem(
                      label: context.strings.myAccount,
                      icon: AppIcons.icMyAccount,
                      activeIcon: AppIcons.icMyAccount,
                      onMenuTap: () async {},
                    ),
                    _BuildNavItem(
                      label: context.strings.planTogether,
                      icon: AppIcons.icPlanTogether,
                      activeIcon: AppIcons.icPlanTogether,
                      onMenuTap: () async {},
                    ),
                    _BuildNavItem(
                      label: context.strings.settingManagement,
                      icon: AppIcons.icSetting,
                      activeIcon: AppIcons.icSetting,
                      onMenuTap: () async {},
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                PremiumContentWidget(
                  icon: AppIcons.icBuyPremium,
                  message: context.strings.buyPremiumDescription,
                  button: ElevatedButton(
                    onPressed: () {},
                    child: Text(context.strings.buy),
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: AppColors.greenPrimary,
                      minimumSize: const Size(0, 0),
                      padding: EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      textStyle: context.textStyles.textStyle14.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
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
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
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
              const SizedBox(width: 16),
              Text(
                data.name,
                style: context.textStyles.textStyle20.copyWith(
                  fontWeight: FontWeight.w600,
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
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child: Column(children: items),
    );
  }
}

class _BuildNavItem extends StatelessWidget {
  const _BuildNavItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
    this.selected = false,
    this.onMenuTap,
  });

  final String label;
  final String icon;
  final String activeIcon;
  final bool selected;
  final VoidCallback? onMenuTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SvgPicture.asset(
        selected ? activeIcon : icon,
        colorFilter: selected
            ? ColorFilter.mode(Theme.of(context).primaryColor, BlendMode.srcIn)
            : null,
      ),
      title: Text(
        label,
        style: context.textStyles.textStyle16.copyWith(
          color: selected
              ? Theme.of(context).primaryColor
              : AppColors.cTextLight,
        ),
      ),
      style: ListTileStyle.drawer,
      onTap: onMenuTap,
      dense: true,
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
              const SizedBox(width: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.strings.appName,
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
                      SizedBox(width: 3),
                      Icon(
                        Icons.favorite,
                        color: AppColors.greenPrimary,
                        size: 14,
                      ),
                      SizedBox(width: 3),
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
          const SizedBox(height: 10),
          Divider(),
          const SizedBox(height: 10),
          Text(
            context.strings.followPerfectWeddingPlannerOnSocialMedia,
            textAlign: TextAlign.center,
            style: context.textStyles.textStyle10.copyWith(
              fontWeight: FontWeight.w500,
              color: AppColors.cTextLight,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(AppIcons.icTiktok),
              const SizedBox(width: 16),
              SvgPicture.asset(AppIcons.icInstagram),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                onPressed: () {},
                child: Text(
                  context.strings.giveFeedback,
                  style: context.textStyles.textStyle10.copyWith(
                    color: AppColors.greenPrimary,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text('•', style: TextStyle(color: AppColors.greenPrimary)),
              const SizedBox(width: 8),
              TextButton(
                onPressed: () {},
                child: Text(
                  context.strings.rateThisApp,
                  style: context.textStyles.textStyle10.copyWith(
                    color: AppColors.greenPrimary,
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

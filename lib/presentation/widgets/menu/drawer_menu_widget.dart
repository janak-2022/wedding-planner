import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class DrawerMenuWidget extends StatelessWidget {
  const DrawerMenuWidget(this.context, {super.key, required this.theme});

  final BuildContext context;
  final ThemeType theme;

  void _onThemeChanged(BuildContext context, {ThemeType? theme}) {
    context.read<ThemeCubit>().changeTheme(theme ?? ThemeType.green);
    Scaffold.of(context).closeDrawer();
  }

  void _onLoadPreviousTheme() {
    context.read<ThemeCubit>().changeTheme(theme);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.8,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      backgroundColor: AppColors.cDrawerBackground,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 56),
          InkWell(
            splashColor: Colors.transparent,
            onTap: () => ProfileRoute().push<void>(context),
            child: _BuildProfileSection(),
          ),
          Divider(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              children: [
                BuildMenuSection(
                  items: [
                    _DrawerMenuItemWidget(
                      label: context.strings.home,
                      icon: AppIcons.icHomeInactive,
                      activeIcon: AppIcons.icHomeActive,
                      selected: context.routeName == RoutesNames.home,
                      onMenuTap: () {
                        _onThemeChanged(context);
                        HomeRoute().go(context);
                      },
                    ),
                    _DrawerMenuItemWidget(
                      label: context.strings.checklist,
                      icon: AppIcons.icChecklistInactive,
                      activeIcon: AppIcons.icChecklistActive,
                      selected: context.routeName == RoutesNames.checklist,
                      onMenuTap: () {
                        _onThemeChanged(context);
                        ChecklistRoute().go(context);
                      },
                    ),
                    _DrawerMenuItemWidget(
                      label: context.strings.guestList,
                      icon: AppIcons.icGuestsInactive,
                      activeIcon: AppIcons.icGuestsActive,
                      selected: context.routeName == RoutesNames.guests,
                      onMenuTap: () {
                        _onThemeChanged(context, theme: ThemeType.blue);
                        GuestsRoute().go(context);
                      },
                    ),
                    _DrawerMenuItemWidget(
                      label: context.strings.budget,
                      icon: AppIcons.icBudgetInactive,
                      activeIcon: AppIcons.icBudgetActive,
                      selected: context.routeName == RoutesNames.budget,
                      onMenuTap: () {
                        _onThemeChanged(context, theme: ThemeType.pink);
                        BudgetRoute().go(context);
                      },
                    ),
                    _DrawerMenuItemWidget(
                      label: context.strings.supplier,
                      icon: AppIcons.icSupplierInactive,
                      activeIcon: AppIcons.icSupplierActive,
                      selected: context.routeName == RoutesNames.supplier,
                      onMenuTap: () {
                        _onThemeChanged(context, theme: ThemeType.orange);
                        SupplierRoute().go(context);
                      },
                    ),
                    _DrawerMenuItemWidget(
                      label: context.strings.gifts,
                      icon: AppIcons.icMyEarnings,
                      activeIcon: AppIcons.icMyEarnings,
                      selected: context.routeName == RoutesNames.guestGifts,
                      onMenuTap: () async {
                        _onThemeChanged(context);
                        await GuestGiftsRoute().push<void>(context);
                        _onLoadPreviousTheme();
                      },
                    ),
                    _DrawerMenuItemWidget(
                      label: context.strings.countdown,
                      icon: AppIcons.icCountdown,
                      activeIcon: AppIcons.icCountdown,
                      onMenuTap: () async {
                        _onThemeChanged(context);
                        await CountdownRoute().push<void>(context);
                        _onLoadPreviousTheme();
                      },
                    ),
                    _DrawerMenuItemWidget(
                      label: context.strings.timetable,
                      icon: AppIcons.icTimetable,
                      activeIcon: AppIcons.icTimetable,
                      onMenuTap: () async {
                        _onThemeChanged(context);
                        await TimetablesRoute().push<void>(context);
                        _onLoadPreviousTheme();
                      },
                    ),
                    _DrawerMenuItemWidget(
                      label: context.strings.notes,
                      icon: AppIcons.icNote,
                      activeIcon: AppIcons.icNote,
                      onMenuTap: () async {
                        _onThemeChanged(context);
                        await NotesRoute().push<void>(context);
                        _onLoadPreviousTheme();
                      },
                    ),
                    _DrawerMenuItemWidget(
                      label: context.strings.usefulInformation,
                      icon: AppIcons.icUsefulInformation,
                      activeIcon: AppIcons.icUsefulInformation,
                      onMenuTap: () async {
                        _onThemeChanged(context);
                        await TipsRoute().push<void>(context);
                        _onLoadPreviousTheme();
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                BuildMenuSection(
                  items: [
                    _DrawerMenuItemWidget(
                      label: context.strings.myAccount,
                      icon: AppIcons.icMyAccount,
                      activeIcon: AppIcons.icMyAccount,
                      onMenuTap: () async {
                        _onThemeChanged(context);
                        await AccountRoute().push<void>(context);
                        _onLoadPreviousTheme();
                      },
                    ),
                    _DrawerMenuItemWidget(
                      label: context.strings.planTogether,
                      icon: AppIcons.icPlanTogether,
                      activeIcon: AppIcons.icPlanTogether,
                      onMenuTap: () async {
                        _onThemeChanged(context);
                        await PlanTogetherRoute().push<void>(context);
                        _onLoadPreviousTheme();
                      },
                    ),
                    _DrawerMenuItemWidget(
                      label: context.strings.settingManagement,
                      icon: AppIcons.icSetting,
                      activeIcon: AppIcons.icSetting,
                      onMenuTap: () async {
                        _onThemeChanged(context);
                        await SettingsRoute().push<void>(context);
                        _onLoadPreviousTheme();
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                PremiumContentWidget(
                  icon: AppIcons.icBuyPremium,
                  message: context.strings.buyPremiumDescription,
                  button: context.strings.buy,
                  onTap: () async {
                    final result = await showBuyPremiumAlert(context);
                    if (result == true) {
                      _onThemeChanged(context);
                      SubscriptionsRoute().push<void>(context);
                      _onLoadPreviousTheme();
                    }
                  },
                ),
                const SizedBox(height: 16),
                DrawerFooterWidget(),
                const SizedBox(height: 16),
                _VersionInfoWidget(),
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
                backgroundColor: AppColors.greenPrimary.withValues(alpha: 0.3),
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

class _DrawerMenuItemWidget extends StatelessWidget {
  const _DrawerMenuItemWidget({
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
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      onTap: onMenuTap,
      dense: true,
    );
  }
}

class DrawerFooterWidget extends StatelessWidget {
  const DrawerFooterWidget();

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
          FooterLogoContent(),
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
                onPressed: () => FeedbackRoute().push<void>(context),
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
                onPressed: () => rateTheApp(context),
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

class _VersionInfoWidget extends StatelessWidget {
  const _VersionInfoWidget();

  Future<String> _getVersionDetails() async {
    final build = await buildNumber;
    final versionCode = await version;

    return 'v$versionCode ($build)';
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FutureBuilder(
        future: _getVersionDetails(),
        builder: (context, snapshot) {
          return Text(
            snapshot.data ?? '',
            style: context.textStyles.textStyle12.copyWith(
              color: AppColors.cTextLight,
            ),
          );
        },
      ),
    );
  }
}

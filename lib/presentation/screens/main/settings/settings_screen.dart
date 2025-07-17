import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:perfect_wedding_planner/presentation/widgets/footer/footer_logo_content.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.settingManagement),
      backgroundColor: AppColors.cTabBackground,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.strings.languageCurrency,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _LanguageDropDownWidget()),
                SizedBox(width: 16),
                Expanded(child: _CurrencyDropDownWidget()),
              ],
            ),
            SizedBox(height: 16),
            Text(
              context.strings.myWeddingDetails,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 16),
            _BuildMenuSection(
              items: [
                _BuildMenuItem(
                  label: context.strings.notification,
                  icon: AppIcons.icNotification,
                  onMenuTap: () {
                    NotificationsRoute().push<void>(context);
                  },
                ),
                _BuildMenuItem(
                  label: context.strings.changePassword,
                  icon: AppIcons.icLock,
                  onMenuTap: () => ChangePasswordRoute().push<void>(context),
                ),
                _BuildMenuItem(
                  label: context.strings.customizeCategories,
                  icon: AppIcons.icCategory,
                  onMenuTap: () => CategoriesRoute().push<void>(context),
                ),
              ],
            ),
            SizedBox(height: 16),
            Text(
              context.strings.other,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 16),
            _BuildMenuSection(
              items: [
                _BuildMenuItem(
                  label: context.strings.faqs,
                  icon: AppIcons.icFaq,
                  onMenuTap: () {},
                ),
                _BuildMenuItem(
                  label: context.strings.contactUs,
                  icon: AppIcons.icContactUs,
                  onMenuTap: () {
                    ContactUsRoute().push<void>(context);
                  },
                ),
                _BuildMenuItem(
                  label: context.strings.rateUs,
                  icon: AppIcons.icStarOutline,
                  onMenuTap: () {},
                ),
                _BuildMenuItem(
                  label: context.strings.requestAFeature,
                  icon: AppIcons.icRequestAFeature,
                  onMenuTap: () {
                    FeatureRequestRoute().push<void>(context);
                  },
                ),
                _BuildMenuItem(
                  label: context.strings.submitFeedback,
                  icon: AppIcons.icSubmitFeedback,
                  onMenuTap: () {
                    SubmitFeedbackRoute().push<void>(context);
                  },
                ),
              ],
            ),
            SizedBox(height: 16),
            Text(
              context.strings.cmsSection,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 16),
            _BuildMenuSection(
              items: [
                _BuildMenuItem(
                  label: context.strings.privacyPolicy,
                  icon: AppIcons.icPrivacyPolicy,
                  onMenuTap: () {
                    final type = StaticPage.privacyPolicy;
                    StaticPageRoute($extra: type).push<void>(context);
                  },
                ),
                _BuildMenuItem(
                  label: context.strings.termsConditions,
                  icon: AppIcons.icTermsCondition,
                  onMenuTap: () {
                    final type = StaticPage.termsAndConditions;
                    StaticPageRoute($extra: type).push<void>(context);
                  },
                ),

                _BuildMenuItem(
                  label: context.strings.aboutUs,
                  icon: AppIcons.icAboutUs,
                  onMenuTap: () {
                    final type = StaticPage.aboutUs;
                    StaticPageRoute($extra: type).push<void>(context);
                  },
                ),
              ],
            ),
            SizedBox(height: 16),
            Text(
              context.strings.dangerZone,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 16),
            _BuildMenuSection(
              items: [
                _BuildMenuItem(
                  label: context.strings.logout,
                  icon: AppIcons.icLogout,
                  onMenuTap: () {
                    context.read<ProfileCubit>().onLogout(context);
                  },
                ),
                _BuildMenuItem(
                  label: context.strings.deleteAccount,
                  icon: AppIcons.icDeleteOutline,
                  onMenuTap: () {
                    context.read<ProfileCubit>().onDeleteAccount(context);
                  },
                ),
              ],
            ),

            SizedBox(height: 42),
            FooterLogoContent(),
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

class _LanguageDropDownWidget extends StatelessWidget {
  const _LanguageDropDownWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileCubit>();

    return ProfileBuilderWidget(
      builder: (context, data) {
        return CustomFormDropdownButton2<Language>(
          key: ValueKey(data.getLanguage()),
          value: data.getLanguage(),
          hint: context.strings.selectLanguage,
          dropdownItems: List<Language>.from(Language.values.map((e) => e)),
          itemBuilder: (item, index) {
            return Row(
              children: [
                Text(
                  item.flag,
                  style: context.textStyles.textStyle28.copyWith(height: 1),
                ),
                const SizedBox(width: 10),
                Text(
                  item.languageName,
                  style: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.cTextDark,
                    // : AppColors.cTextLight,
                  ),
                ),
              ],
            );
          },
          onChanged: (item) {
            final params = data.copyWith(language: item?.languageCode ?? '');
            cubit.onUpdateSettings(context, params);
          },
        );
      },
    );
  }
}

class _CurrencyDropDownWidget extends StatelessWidget {
  const _CurrencyDropDownWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileCubit>();

    return ProfileBuilderWidget(
      builder: (context, data) {
        logger.fine(data.currency);
        logger.fine(data.getCurrency().name);

        return CustomFormDropdownButton2<Currency>(
          key: ValueKey(data.getCurrency()),
          value: data.getCurrency(),
          hint: context.strings.selectCurrency,
          dropdownItems: List<Currency>.from(Currency.values.map((e) => e)),
          itemBuilder: (item, index) {
            return SizedBox(
              width: double.infinity,
              child: Text(
                item.display,
                style: context.textStyles.textStyle16.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.cTextDark,
                  // : AppColors.cTextLight,
                ),
              ),
            );
          },
          onChanged: (item) {
            final params = data.copyWith(currency: item?.currencyCode ?? '');
            cubit.onUpdateSettings(context, params);
          },
        );
      },
    );
  }
}

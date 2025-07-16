import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    context.read<AuthCubit>().initParams();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(),
      backgroundColor: Colors.white,
      body: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Form(
              key: cubit.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.strings.login,
                    style: context.textStyles.textStyle28.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    context.strings.loginSubtitle,
                    style: context.textStyles.textStyle14,
                  ),
                  SizedBox(height: 30),
                  _ToggleButtonWidget(),
                  SizedBox(height: 20),
                  _UserDetailsWidget(),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ValueListenableBuilder(
                        valueListenable: cubit.rememberMe,
                        builder: (context, snapshot, _) {
                          return TextButton.icon(
                            onPressed: () => cubit.rememberMe.value = !snapshot,
                            label: Text(context.strings.rememberMe),
                            style: TextButton.styleFrom(
                              foregroundColor: AppColors.cTextDark,
                            ),
                            icon: IgnorePointer(
                              child: CheckboxWidget(
                                value: snapshot,
                                onChanged: (value) {},
                              ),
                            ),
                          );
                        },
                      ),
                      TextButton(
                        onPressed: () => PhoneNumberRoute().push<bool>(context),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.cTextDark,
                        ),
                        child: Text(context.strings.forgotPassword),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  _GDPRContentWidget(),
                  const SizedBox(height: 26),
                  ButtonWidget.elevated(
                    text: context.strings.login,
                    autoResize: false,
                    state: cubit.isLoading(context)
                        ? ButtonState.loading
                        : ButtonState.enable,
                    onPressed: () => cubit.login(context),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(child: Divider()),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(5, 2, 5, 4),
                        child: Text(
                          context.strings.or,
                          style: context.textStyles.textStyle14.copyWith(
                            color: AppColors.cTextLight,
                          ),
                        ),
                      ),
                      Expanded(child: Divider()),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _SocialIcon(
                        icon: AppIcons.icFacebook,
                        onTap: () => cubit.onSocialAuth(
                          context,
                          type: AuthType.facebook,
                        ),
                      ),
                      SizedBox(width: 20),
                      _SocialIcon(
                        icon: AppIcons.icApple,
                        onTap: () =>
                            cubit.onSocialAuth(context, type: AuthType.apple),
                      ),
                      SizedBox(width: 20),
                      _SocialIcon(
                        icon: AppIcons.icGoogle,
                        onTap: () =>
                            cubit.onSocialAuth(context, type: AuthType.google),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Center(
                    child: Text(
                      context.strings.doNotHaveAnAccount,
                      style: context.textStyles.textStyle16.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Center(
                    child: TextButton(
                      child: Text(context.strings.registerNow),
                      onPressed: () {
                        if (!cubit.isLoading(context)) {
                          RegisterRoute().push<bool>(context);
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ToggleButtonWidget extends StatelessWidget {
  const _ToggleButtonWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.isPhoneSelected,
      builder: (context, snapshot, _) {
        return Container(
          height: 48,
          padding: EdgeInsets.symmetric(vertical: 4, horizontal: 4),
          decoration: BoxDecoration(
            color: AppColors.cToggleBackground,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              _buildSwitchWidget(
                context: context,
                text: context.strings.phoneNumber,
                snapshot: snapshot,
                enabled: cubit.isLoading(context) ? false : true,
                onTap: () => cubit.isPhoneSelected.value = true,
              ),
              _buildSwitchWidget(
                context: context,
                text: context.strings.email,
                snapshot: !snapshot,
                enabled: cubit.isLoading(context) ? false : true,
                onTap: () => cubit.isPhoneSelected.value = false,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSwitchWidget({
    required BuildContext context,
    required String text,
    required bool snapshot,
    required VoidCallback onTap,
    bool enabled = true,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: enabled ? () => onTap.call() : null,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: snapshot
                ? AppColors.greenPrimarySwatch.shade50
                : Colors.transparent,
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: context.textStyles.textStyle14.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class _UserDetailsWidget extends StatelessWidget {
  const _UserDetailsWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.isPhoneSelected,
      builder: (context, snapshot, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            snapshot
                ? MobileNumberInputWidget(
                    controller: cubit.phone,
                    enabled: cubit.isLoading(context) ? false : true,
                    validator: (value) =>
                        context.validator.validatePhoneNumber(value),
                  )
                : InputTextWidget(
                    controller: cubit.email,
                    hintText: context.strings.email,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    autoValidateMode: AutovalidateMode.onUserInteraction,
                    prefixIcon: SvgPicture.asset(AppIcons.icMail),
                    enabled: cubit.isLoading(context) ? false : true,
                    validator: (value) =>
                        context.validator.validateEmail(value),
                  ),
            SizedBox(height: 16),
            child ?? SizedBox.shrink(),
          ],
        );
      },
      child: InputTextWidget(
        controller: cubit.password,
        isPassword: true,
        hintText: context.strings.password,
        textInputAction: TextInputAction.done,
        autoValidateMode: AutovalidateMode.onUserInteraction,
        prefixIcon: SvgPicture.asset(AppIcons.icLock),
        onSubmitted: (_) => cubit.login(context),
        enabled: cubit.isLoading(context) ? false : true,
        validator: (value) => context.validator.validatePassword(value),
      ),
    );
  }
}

class _SocialIcon extends StatelessWidget {
  const _SocialIcon({required this.icon, required this.onTap});

  final String icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: SvgPicture.asset(icon),
      onPressed: () => onTap.call(),
    );
  }
}

class _GDPRContentWidget extends StatelessWidget {
  const _GDPRContentWidget();

  void _onGotoPrivacyPolicy(BuildContext context) {
    StaticPageRoute($extra: StaticPage.privacyPolicy).push<void>(context);
    context.read<AuthCubit>().isAgreeToGDPR.value = true;
  }

  void _onGotoTermsAndCondition(BuildContext context) {
    StaticPageRoute($extra: StaticPage.termsAndConditions).push<void>(context);
    context.read<AuthCubit>().isAgreeToGDPR.value = true;
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.isAgreeToGDPR,
      builder: (context, snapshot, _) {
        return TextButton(
          onPressed: () => cubit.isAgreeToGDPR.value = !snapshot,
          style: TextButton.styleFrom(
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            padding: EdgeInsets.fromLTRB(0, 6, 50, 6),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CheckboxWidget(
                value: snapshot,
                onChanged: (value) => cubit.isAgreeToGDPR.value = !snapshot,
              ),
              SizedBox(width: 10),
              RichText(
                text: TextSpan(
                  style: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.cTextDark,
                  ),
                  children: [
                    TextSpan(text: context.strings.agreeTo),
                    TextSpan(text: ' '),
                    TextSpan(
                      text: context.strings.gdpr,
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        color: AppColors.greenPrimary,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () => _onGotoPrivacyPolicy(context),
                    ),
                    TextSpan(text: ' '),
                    TextSpan(
                      text: context.strings.termsConditions,
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        color: AppColors.greenPrimary,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () => _onGotoTermsAndCondition(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

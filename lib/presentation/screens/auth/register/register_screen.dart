import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class RegisterScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RegisterCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(),
      bottomNavigationBar: BottomContainerWidget(
        child: ButtonWidget.elevated(
          text: context.strings.continueTxt,
          onPressed: () => cubit.onRegisterUser(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Form(
          key: cubit.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.strings.signupTitle,
                style: context.textStyles.textStyle28.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 10),
              Text(
                context.strings.signupSubtitle,
                style: context.textStyles.textStyle14,
              ),
              SizedBox(height: 30),
              _UserDetailsWidget(),
              SizedBox(height: 16),
              _InvitationCodeWidget(),
              const SizedBox(height: 10),
              _GDPRContentWidget(),
              SizedBox(height: 30),
              Text(
                context.strings.alreadyHaveAnAccount,
                style: context.textStyles.textStyle16.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              TextButton(
                child: Text(context.strings.login),
                onPressed: () => context.pop(),
              ),
            ],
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
    final cubit = context.read<RegisterCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InputTextWidget(
          controller: cubit.name,
          hintText: context.strings.name,
          keyboardType: TextInputType.name,
          prefixIcon: SvgPicture.asset(AppIcons.icPersonMale),
          autoValidateMode: AutovalidateMode.onUserInteraction,
          textInputAction: TextInputAction.next,
          validator: (value) => context.validator.validateName(value),
        ),
        SizedBox(height: 16),
        InputTextWidget(
          controller: cubit.email,
          hintText: context.strings.email,
          prefixIcon: SvgPicture.asset(AppIcons.icMail),
          keyboardType: TextInputType.emailAddress,
          autoValidateMode: AutovalidateMode.onUserInteraction,
          textInputAction: TextInputAction.next,
          validator: (value) => context.validator.validateEmail(value),
        ),
        SizedBox(height: 16),
        InputTextWidget(
          controller: cubit.password,
          hintText: context.strings.password,
          prefixIcon: SvgPicture.asset(AppIcons.icLock),
          isPassword: true,
          keyboardType: TextInputType.visiblePassword,
          autoValidateMode: AutovalidateMode.onUserInteraction,
          textInputAction: TextInputAction.next,
          validator: (value) => context.validator.validatePassword(value),
        ),
        SizedBox(height: 16),
        InputTextWidget(
          controller: cubit.conPassword,
          hintText: context.strings.confirmPassword,
          isPassword: true,
          keyboardType: TextInputType.visiblePassword,
          autoValidateMode: AutovalidateMode.onUserInteraction,
          textInputAction: TextInputAction.next,
          prefixIcon: SvgPicture.asset(AppIcons.icLock),
          validator: (value) {
            return context.validator.validateConfirmPassword(
              cubit.password.text,
              value,
            );
          },
        ),
      ],
    );
  }
}

class _InvitationCodeWidget extends StatelessWidget {
  const _InvitationCodeWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RegisterCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextButton.icon(
          label: Text(context.strings.doYouHaveAnyInvitationCode),
          iconAlignment: IconAlignment.end,
          icon: InfoIconWidget(size: 16, onTap: () {}),
          style: TextButton.styleFrom(foregroundColor: AppColors.cTextDark),
          onPressed: () {
            showInvitationInformationDialog(
              context,
              message: context.strings.invitationDetails,
            );
          },
        ),
        SizedBox(height: 10),
        InputTextWidget(
          controller: cubit.invitationCode,
          hintText: context.strings.inviteCode,
          textInputAction: TextInputAction.done,
          keyboardType: TextInputType.text,
          prefixIcon: SvgPicture.asset(AppIcons.icMailOpen),
          onSubmitted: (_) => cubit.onRegisterUser(context),
        ),
      ],
    );
  }
}

class _GDPRContentWidget extends StatelessWidget {
  const _GDPRContentWidget();

  void _onGotoPrivacyPolicy(BuildContext context) {
    StaticPageRoute($extra: StaticPage.privacyPolicy).push<void>(context);
    context.read<RegisterCubit>().isAgreeToGDPR.value = true;
  }

  void _onGotoTermsAndCondition(BuildContext context) {
    StaticPageRoute($extra: StaticPage.termsAndConditions).push<void>(context);
    context.read<RegisterCubit>().isAgreeToGDPR.value = true;
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RegisterCubit>();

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

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class RegisterScreen extends StatefulWidget {
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  void initState() {
    super.initState();
    final inviteCode = context.read<AuthCubit>().invitationCode.text;
    final referralCode = context.read<AuthCubit>().referralCode.text;

    context.read<RegisterCubit>().invitationCode.text = inviteCode;
    context.read<RegisterCubit>().referralCode.text = referralCode;

    context.read<AuthCubit>().clearInvitation();
  }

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
              _CodeWidget(),
              const SizedBox(height: 10),
              GDPRContentWidget(isAgreeToGDPR: cubit.isAgreeToGDPR),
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
          textCapitalization: TextCapitalization.words,
          inputFormatters: [CapitalizeWordsFormatter()],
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

class _CodeWidget extends StatelessWidget {
  const _CodeWidget();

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
          textInputAction: TextInputAction.next,
          keyboardType: TextInputType.text,
          prefixIcon: SvgPicture.asset(AppIcons.icMailOpen),
        ),
        SizedBox(height: 16),
        TextButton.icon(
          label: Text(context.strings.doYouHaveAnyReferralCode),
          iconAlignment: IconAlignment.end,
          icon: InfoIconWidget(size: 16, onTap: () {}),
          style: TextButton.styleFrom(foregroundColor: AppColors.cTextDark),
          onPressed: () {
            showInvitationInformationDialog(
              context,
              message: context.strings.referralDetails,
            );
          },
        ),
        SizedBox(height: 10),
        InputTextWidget(
          controller: cubit.referralCode,
          hintText: context.strings.referralCode,
          textInputAction: TextInputAction.done,
          keyboardType: TextInputType.text,
          prefixIcon: SvgPicture.asset(AppIcons.icMailOpen),
          onSubmitted: (_) => cubit.onRegisterUser(context),
        ),
      ],
    );
  }
}
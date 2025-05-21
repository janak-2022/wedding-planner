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
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => PhoneNumberRoute().push<bool>(context),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.cTextDark,
                      ),
                      child: Text(context.strings.forgotPassword),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ButtonWidget(
                    text: context.strings.login,
                    autoResize: false,
                    state: state.maybeWhen(
                      authenticating: () => ButtonState.loading,
                      orElse: () => ButtonState.enable,
                    ),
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
                    children: const [
                      _SocialIcon(icon: AppIcons.icFacebook),
                      SizedBox(width: 30),
                      _SocialIcon(icon: AppIcons.icApple),
                      SizedBox(width: 30),
                      _SocialIcon(icon: AppIcons.icGoogle),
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
                        cubit.state.maybeWhen(
                          authenticating: () => null,
                          orElse: () => RegisterRoute().push<bool>(context),
                        );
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
                enabled: cubit.state.maybeWhen(
                  authenticating: () => false,
                  orElse: () => true,
                ),
                onTap: () => cubit.isPhoneSelected.value = true,
              ),
              _buildSwitchWidget(
                context: context,
                text: context.strings.email,
                snapshot: !snapshot,
                enabled: cubit.state.maybeWhen(
                  authenticating: () => false,
                  orElse: () => true,
                ),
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
            color:
                snapshot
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
                  enabled: cubit.state.maybeWhen(
                    authenticating: () => false,
                    orElse: () => true,
                  ),
                  validator:
                      (value) => context.validator.validatePhoneNumber(value),
                )
                : InputTextWidget(
                  controller: cubit.email,
                  hintText: context.strings.email,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  prefixIcon: SvgPicture.asset(AppIcons.icMail),
                  enabled: cubit.state.maybeWhen(
                    authenticating: () => false,
                    orElse: () => true,
                  ),
                  validator: (value) => context.validator.validateEmail(value),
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
        enabled: cubit.state.maybeWhen(
          authenticating: () => false,
          orElse: () => true,
        ),
        validator: (value) => context.validator.validatePassword(value),
      ),
    );
  }
}

class _SocialIcon extends StatelessWidget {
  final String icon;

  const _SocialIcon({required this.icon});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(icon);
  }
}

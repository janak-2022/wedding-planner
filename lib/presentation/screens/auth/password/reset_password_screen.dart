import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PasswordCubit>();

    return BlocBuilder<PasswordCubit, PasswordState>(
      builder: (context, state) {
        return ScaffoldWidget(
          appBar: AppBarWidget(),
          bottomNavigationBar: BottomContainerWidget(
            child: ButtonWidget(
              text: context.strings.createNewPassword,
              state: state.maybeWhen(
                loading: () => ButtonState.loading,
                orElse: () => ButtonState.enable,
              ),
              onPressed: () => cubit.onResetPassword(context),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Form(
              key: cubit.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.strings.resetPasswordTitle,
                    style: context.textStyles.textStyle28.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    context.strings.resetPasswordSubtitle,
                    style: context.textStyles.textStyle14,
                  ),
                  SizedBox(height: 30),
                  InputTextWidget(
                    controller: cubit.password,
                    isPassword: true,
                    hintText: context.strings.password,
                    textInputAction: TextInputAction.done,
                    autoValidateMode: AutovalidateMode.onUserInteraction,
                    prefixIcon: SvgPicture.asset(AppIcons.icLock),
                    onSubmitted: (_) => cubit.onResetPassword(context),
                    enabled: cubit.state.maybeWhen(
                      loading: () => false,
                      orElse: () => true,
                    ),
                    validator:
                        (value) => context.validator.validatePassword(value),
                  ),
                  Spacer(),
                  InformationMessageWidget(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class InformationMessageWidget extends StatelessWidget {
  const InformationMessageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cInfoBackground.withAlpha(26),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: TextButton.icon(
        onPressed: null,
        icon: Padding(
          padding: const EdgeInsets.only(right: 2),
          child: Icon(Icons.info, color: AppColors.cInfoBackground),
        ),
        label: Text(
          context.strings.resetPasswordInfo,
          style: context.textStyles.textStyle10.copyWith(
            fontWeight: FontWeight.w400,
            color: AppColors.cTextLight,
          ),
        ),
      ),
    );
  }
}

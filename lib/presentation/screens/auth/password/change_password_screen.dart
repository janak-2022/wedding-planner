import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PasswordCubit>();

    return BlocBuilder<PasswordCubit, PasswordState>(
      builder: (context, state) {
        return ScaffoldWidget(
          appBar: AppBarWidget(title: context.strings.changePassword),
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Form(
              key: cubit.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 30),
                  SvgPicture.asset(AppImages.imgChangePassword, width: 192, height: 192),
                  const SizedBox(height: 40),
                  InputTextWidget(
                    controller: cubit.password,
                    hintText: context.strings.oldPassword,
                    prefixIcon: SvgPicture.asset(AppIcons.icLock),
                    isPassword: true,
                    keyboardType: TextInputType.visiblePassword,
                    autoValidateMode: AutovalidateMode.onUserInteraction,
                    textInputAction: TextInputAction.next,
                    enabled: state.maybeWhen(
                      loading: () => false,
                      orElse: () => true,
                    ),
                    validator: (value) =>
                        context.validator.validatePassword(value),
                  ),
                  SizedBox(height: 16),
                  InputTextWidget(
                    controller: cubit.newPassword,
                    hintText: context.strings.newPassword,
                    prefixIcon: SvgPicture.asset(AppIcons.icLock),
                    isPassword: true,
                    keyboardType: TextInputType.visiblePassword,
                    autoValidateMode: AutovalidateMode.onUserInteraction,
                    textInputAction: TextInputAction.next,
                    enabled: state.maybeWhen(
                      loading: () => false,
                      orElse: () => true,
                    ),
                    validator: (value) => context.validator.validateNewPassword(
                      cubit.password.text,
                      value,
                    ),
                  ),
                  SizedBox(height: 16),
                  InputTextWidget(
                    controller: cubit.confirmPassword,
                    hintText: context.strings.confirmPassword,
                    isPassword: true,
                    keyboardType: TextInputType.visiblePassword,
                    autoValidateMode: AutovalidateMode.onUserInteraction,
                    textInputAction: TextInputAction.next,
                    prefixIcon: SvgPicture.asset(AppIcons.icLock),
                    enabled: state.maybeWhen(
                      loading: () => false,
                      orElse: () => true,
                    ),
                    validator: (value) {
                      return context.validator.validateConfirmPassword(
                        cubit.newPassword.text,
                        value,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: BottomContainerWidget(
            child: ButtonWidget.elevated(
              text: context.strings.changePassword,
              state: state.maybeWhen(
                loading: () => ButtonState.loading,
                orElse: () => ButtonState.enable,
              ),
              onPressed: () => cubit.onChangePassword(context),
            ),
          ),
        );
      },
    );
  }
}

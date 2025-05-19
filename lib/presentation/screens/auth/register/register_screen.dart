import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class RegisterScreen extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RegisterCubit>();

    return ScaffoldWidget(
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(15),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title and Description
                    Text(
                      context.strings.createYourAccount,
                      style: context.textStyles.textStyle28.copyWith(
                        fontWeight: FontWeight.w600
                      ),
                    ),
                    SizedBox(height: 15),
                    Text(
                      context.strings.welcomeToPerfectWeddingPlanner,
                      style: context.textStyles.textStyle14,
                    ),
                    SizedBox(height: 15),
                    InputTextWidget(
                      controller: cubit.nameController,
                      hintText: context.strings.name,
                      prefixIcon: SvgPicture.asset(AppIcons.icPerson, height: 15, width: 15,),
                      autoValidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        return context.validator.validateEmptyField(value, context.strings.erNameEmpty);
                      },
                    ),
                    SizedBox(height: 15),
                    InputTextWidget(
                      controller: cubit.emailController,
                      hintText: context.strings.email,
                      prefixIcon: SvgPicture.asset(AppIcons.icMail),
                      keyboardType: TextInputType.emailAddress,
                      autoValidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        return context.validator.validateEmail(value);
                      },
                    ),
                    SizedBox(height: 15),
                    InputTextWidget(
                      controller: cubit.passwordController,
                      hintText: context.strings.password,
                      prefixIcon: SvgPicture.asset(AppIcons.icLock),
                      isPassword: true,
                      autoValidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        return context.validator.validatePassword(value);
                      },
                    ),
                    SizedBox(height: 15),
                    InputTextWidget(
                      controller: cubit.confirmPasswordController,
                      hintText: context.strings.confirmPassword,
                      isPassword: true,
                      autoValidateMode: AutovalidateMode.onUserInteraction,
                      prefixIcon: SvgPicture.asset(AppIcons.icLock),
                      validator: (value) {
                        return context.validator.validateConfirmPassword(cubit.passwordController.text, value);
                      },
                    ),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        Text(
                          context.strings.doYouHaveAnyInvitationCode,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        SizedBox(width: 5),
                        SvgPicture.asset(AppIcons.icInfo)
                      ],
                    ),
                    SizedBox(height: 15),
                    InputTextWidget(
                      controller: cubit.inviteCodeController,
                      hintText: context.strings.inviteCode,
                      prefixIcon: SvgPicture.asset(AppIcons.icMailOpen),
                    ),
                    SizedBox(height: 15),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(15),
            child: ButtonWidget(text: context.strings.continueTxt, onPressed: () {
              if (_formKey.currentState!.validate()) {

              }
            }, autoResize: false,),
          ),
        ],
      ),
    );
  }
}
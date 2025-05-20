import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class PhoneNumberScreen extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PhoneNumberCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(),
      bottomNavigationBar: BottomContainerWidget(
        child: ButtonWidget(
          text: context.strings.sendCode,
          onPressed: () => cubit.sendVerification(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.strings.verifyYourPhoneNumber,
                style: context.textStyles.textStyle28.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 10),
              Text(
                context.strings.weWillSendYourCodeItHelpsKeepYourAccountSecure,
                style: context.textStyles.textStyle14,
              ),
              SizedBox(height: 30),
              MobileNumberInputWidget(controller: cubit.phone),
              SizedBox(height: 30),
              Text(
                context.strings.alreadyHaveAnAccount,
                style: context.textStyles.textStyle16.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              TextButton(
                style: TextButton.styleFrom(
                  minimumSize: Size.zero,
                  padding: EdgeInsets.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: () {},
                child: Text(
                  context.strings.login,
                  style: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.greenPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

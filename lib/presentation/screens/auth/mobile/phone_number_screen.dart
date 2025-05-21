import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class PhoneNumberScreen extends StatefulWidget {
  @override
  State<PhoneNumberScreen> createState() => _PhoneNumberScreenState();
}

class _PhoneNumberScreenState extends State<PhoneNumberScreen> {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PhoneCubit>()..init(context);

    return BlocBuilder<PhoneCubit, PhoneState>(
      builder: (context, state) {
        return ScaffoldWidget(
          appBar: AppBarWidget(),
          bottomNavigationBar: BottomContainerWidget(
            child: ButtonWidget(
              text: context.strings.sendCode,
              state: state.maybeWhen(
                loading: () => ButtonState.loading,
                orElse: () => ButtonState.enable,
              ),
              onPressed: () => cubit.onSendVerificationCode(context),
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
                    context.strings.phoneNumberTitle,
                    style: context.textStyles.textStyle28.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    context.strings.phoneNumberSubtitle,
                    style: context.textStyles.textStyle14,
                  ),
                  SizedBox(height: 30),
                  MobileNumberInputWidget(
                    controller: cubit.phone,
                    enabled: state.maybeWhen(
                      loading: () => false,
                      orElse: () => true,
                    ),
                    validator:
                        (value) => context.validator.validatePhoneNumber(value),
                  ),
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
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class PhoneVerifyScreen extends StatelessWidget {
  const PhoneVerifyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RegisterCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(),
      bottomNavigationBar: BottomContainerWidget(
        child: ButtonWidget(
          text: context.strings.done,
          onPressed: () => cubit.verifyPhone(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.strings.verifyPhoneTitle,
              style: context.textStyles.textStyle28.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    context.strings.verifyPhoneSubtitle.format([
                      '\n+${cubit.phone.dialCode} ${cubit.phone.mobileNumber}',
                    ]),
                    style: context.textStyles.textStyle14,
                  ),
                ),
                TextButton(
                  onPressed: () => context.pop(),
                  child: Text(context.strings.edit),
                ),
              ],
            ),
            SizedBox(height: 30),
            PinInputWidget(
              filled: true,
              showFieldAsBox: true,
              fieldWidth: 46,
              numberOfFields: 6,
              alignment: Alignment.centerLeft,
              mainAxisAlignment: MainAxisAlignment.start,
              margin: EdgeInsets.only(right: 10),
              hasCustomInputDecoration: true,
              decoration: InputDecoration(
                counterText: "",
              ).applyDefaults(Theme.of(context).inputDecorationTheme),
              textStyle: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w500,
              ),
              handleControllers: (controllers) {
                cubit.onVerificationCodeChanged(controllers);
              },
            ),
            SizedBox(height: 30),
            _TimerWidget(),
          ],
        ),
      ),
    );
  }
}

class _TimerWidget extends StatelessWidget {
  const _TimerWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RegisterCubit>();

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.strings.didNotGetCode,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            TextButton(
              child: Text(context.strings.resendIt),
              onPressed: () => cubit.resendVerificationCode(context),
            ),
          ],
        ),
        Spacer(),
        SvgPicture.asset(AppIcons.icTimer),
        SizedBox(width: 5),
        Text(
          '34s',
          style: context.textStyles.textStyle14.copyWith(
            fontWeight: FontWeight.w700,
            height: 1.3,
          ),
        ),
      ],
    );
  }
}

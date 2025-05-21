import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class PhoneVerifyScreen extends StatelessWidget {
  const PhoneVerifyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RegisterCubit>()..initVerification(context);

    return BlocBuilder<RegisterCubit, RegisterState>(
      builder: (context, state) {
        return ScaffoldWidget(
          appBar: AppBarWidget(),
          bottomNavigationBar: BottomContainerWidget(
            child: ButtonWidget(
              text: context.strings.done,
              state: state.maybeWhen(
                loading: () => ButtonState.loading,
                resend: () => ButtonState.disable,
                orElse: () => ButtonState.enable,
              ),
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
                          '\n${cubit.phone.plusDialCode} ${cubit.phone.mobileNumber}',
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
                  enabled: state.maybeWhen(
                    loading: () => false,
                    resend: () => false,
                    orElse: () => true,
                  ),
                  decoration: InputDecoration(
                    counterText: "",
                  ).applyDefaults(Theme.of(context).inputDecorationTheme),
                  textStyle: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                  handleControllers: (controllers) {
                    final code = controllers.map((c) => c?.text ?? '').join();
                    cubit.verificationCode.text = code;
                  },
                ),
                SizedBox(height: 30),
                _ResendCodeWidget(),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ResendCodeWidget extends StatelessWidget {
  const _ResendCodeWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RegisterCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.resendTimer.remainingTime,
      builder: (context, snapshot, _) {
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
                SizedBox(height: 5),
                _ResendButtonWidget(
                  timer: snapshot,
                  enabled: cubit.state.maybeWhen(
                    loading: () => false,
                    resend: () => false,
                    orElse: () => true,
                  ),
                ),
              ],
            ),
            Spacer(),
            cubit.state.maybeWhen(
              resend: () => LoadingWidget(size: ProgressSize.medium),
              orElse: () => _TimerWidget(timer: snapshot),
            ),
          ],
        );
      },
    );
  }
}

class _ResendButtonWidget extends StatelessWidget {
  const _ResendButtonWidget({required this.enabled, required this.timer});

  final bool enabled;
  final Duration timer;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RegisterCubit>();

    return (enabled && timer.inSeconds == 0).when(
      () => TextButton(
        child: Text(context.strings.resendIt),
        style: Theme.of(context).textButtonTheme.style?.copyWith(
          foregroundColor: WidgetStateProperty.all(
            Theme.of(context).primaryColor,
          ),
        ),
        onPressed: () => cubit.resendVerificationCode(context),
      ),
      () => TextButton(
        child: Text(context.strings.resendIt),
        style: Theme.of(context).textButtonTheme.style?.copyWith(
          foregroundColor: WidgetStateProperty.all(AppColors.cInputIcon),
        ),
        onPressed: null,
      ),
    );
  }
}

class _TimerWidget extends StatelessWidget {
  const _TimerWidget({required this.timer});

  final Duration timer;

  @override
  Widget build(BuildContext context) {
    return timer.inSeconds == 0
        ? SizedBox.shrink()
        : TextButton.icon(
          label: Text(
            '${timer.inSeconds}s',
            style: context.textStyles.textStyle14.copyWith(
              fontWeight: FontWeight.w700,
              height: 1.3,
            ),
          ),
          icon: SvgPicture.asset(AppIcons.icTimer),
          onPressed: null,
        );
  }
}

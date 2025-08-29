import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SubscriptionCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.subscription,
      builder: (context, snapshot, _) {
        return ScaffoldWidget(
          appBar: AppBarWidget(title: context.strings.mySubscriptionPlan),
          backgroundColor: snapshot != null
              ? Colors.white
              : AppColors.cTabBackground,
          bottomNavigationBar: BottomContainerWidget(
            child: TextButton(
              onPressed: () => SubscriptionsRoute().push<void>(context),
              child: Text(context.strings.viewAllPlans),
              style: TextButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 10),
                tapTargetSize: MaterialTapTargetSize.padded,
              ),
            ),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: snapshot != null
                ? ActiveSubscriptionWidget(item: snapshot)
                : _SubscriptionEmptyWidget(),
          ),
        );
      },
    );
  }
}

class _SubscriptionEmptyWidget extends StatelessWidget {
  const _SubscriptionEmptyWidget();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(height: 30),
        Text(
          context.strings.erNoSubscriptionMessage,
          textAlign: TextAlign.center,
          style: context.textStyles.textStyle16.copyWith(
            color: AppColors.cTextLight,
          ),
        ),
        SizedBox(height: 30),
        PremiumContentWidget(
          icon: AppIcons.icBuyPremium,
          message: context.strings.buyPremiumDescription,
          button: context.strings.pro,
          buttonPadding: EdgeInsets.symmetric(
            vertical: 4,
            horizontal: 30,
          ),
          onTap: () async {
            final result = await showBuyPremiumAlert(context);
            if (result == true) {
              SubscriptionsRoute().push<void>(context);
            }
          },
        ),
      ],
    );
  }
}

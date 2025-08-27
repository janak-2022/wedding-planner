import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class SubscriptionLifetimeWidget extends StatelessWidget {
  const SubscriptionLifetimeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SubscriptionCubit>();

    final items = [
      'RSVP Management',
      'Monthly newsletters',
      '10 Categories',
      'Chat Support',
      'Budget trackers, Guests lists, and vendor',
      'Venue Selection.',
    ];

    return Column(
      children: [
        Material(
          color: Colors.white,
          elevation: 4,
          clipBehavior: Clip.hardEdge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                color: Theme.of(context).primaryColor,
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                child: Text(
                  context.strings.mostPopular,
                  style: context.textStyles.textStyle14.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.strings.advancedPlan,
                      style: context.textStyles.textStyle20.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      context.strings.foreverFreePlan,
                      style: context.textStyles.textStyle12.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      '€ 9.99',
                      style: context.textStyles.textStyle48.copyWith(
                        fontWeight: FontWeight.w700,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    SizedBox(height: 20),
                    ListView.separated(
                      itemCount: items.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      separatorBuilder: (_, _) => SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.check_rounded,
                              color: Theme.of(context).primaryColor,
                              size: 20,
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                items[index],
                                style: context.textStyles.textStyle12.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.cTextLight,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    SizedBox(height: 50),
                    ButtonWidget.elevated(
                      text: context.strings.choosePlan,
                      autoResize: false,
                      onPressed: () => cubit.onLifetimePurchase(context),
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

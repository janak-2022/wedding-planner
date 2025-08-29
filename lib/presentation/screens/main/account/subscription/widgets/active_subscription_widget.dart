import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class ActiveSubscriptionWidget extends StatelessWidget {
  const ActiveSubscriptionWidget({required this.item});

  final Subscriptions item;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ActivePlanHeaderWidget(item: item),
        SizedBox(height: 30),
        _ActivePlanDetailsWidget(item: item),
        Divider(thickness: 2, height: 60),
        _ActivePlanSummaryWidget(item: item),
        SizedBox(height: 30),
        _ActivePlanCancelWidget(item: item),
      ],
    );
  }
}

class _ActivePlanHeaderWidget extends StatelessWidget {
  const _ActivePlanHeaderWidget({required this.item});

  final Subscriptions item;

  String _getPlanSubtitle(BuildContext context) {
    return item.product.when(
      monthly: () => _buildSubtitle(context, context.strings.monthly),
      yearly: () => _buildSubtitle(context, context.strings.yearly),
      lifetime: () => '${context.strings.lifetime} | ${context.strings.never}',
    );
  }

  String _buildSubtitle(BuildContext context, String planName) {
    final days = item.remainingDays;
    final unit = days == 1 ? context.strings.day : context.strings.days;
    return '$planName | ${context.strings.planEndIn.format([days, unit])}';
  }

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      background: AppColors.greenPrimary,
      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                item.details.title,
                style: context.textStyles.textStyle14.copyWith(
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              ContainerWidget(
                background: Colors.white,
                padding: EdgeInsets.fromLTRB(10, 8, 10, 10),
                child: Text(
                  item.details.header,
                  style: context.textStyles.textStyle12.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.cTextLight,
                    height: 0.5,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            '${Currency.eur.symbol} ${item.price}',
            style: context.textStyles.textStyle30.copyWith(
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 8),
          Text(
            _getPlanSubtitle(context),
            style: context.textStyles.textStyle14.copyWith(
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivePlanDetailsWidget extends StatelessWidget {
  const _ActivePlanDetailsWidget({required this.item});

  final Subscriptions item;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.strings.planDetails,
          style: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 16),
        ListView.separated(
          itemCount: item.details.features.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          separatorBuilder: (_, _) => SizedBox(height: 10),
          itemBuilder: (context, index) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  AppIcons.icCheckboxSelected,
                  width: 20,
                  height: 20,
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    item.details.features[index],
                    style: context.textStyles.textStyle14.copyWith(
                      fontWeight: FontWeight.w500,
                      color: AppColors.cTextLight,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _ActivePlanSummaryWidget extends StatelessWidget {
  const _ActivePlanSummaryWidget({required this.item});

  final Subscriptions item;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSummaryWidget(
          context,
          context.strings.amount,
          '${Currency.eur.symbol}  ${item.price}',
        ),
        SizedBox(height: 10),
        _buildSummaryWidget(
          context,
          context.strings.startDate,
          item.startDate.todMMMYyyy(),
        ),
        SizedBox(height: 10),
        _buildSummaryWidget(
          context,
          context.strings.endDate,
          item.product.when(
            monthly: () => item.endDate.todMMMYyyy(),
            yearly: () => item.endDate.todMMMYyyy(),
            lifetime: () => context.strings.lifetime,
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryWidget(BuildContext context, String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          title,
          style: context.textStyles.textStyle14.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.cTextLight,
          ),
        ),
        Text(
          value,
          style: context.textStyles.textStyle14.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.cTextLight,
          ),
        ),
      ],
    );
  }
}

class _ActivePlanCancelWidget extends StatelessWidget {
  const _ActivePlanCancelWidget({required this.item});

  final Subscriptions item;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SubscriptionCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.strings.cancelSubscriptionHeader,
          style: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        TextButton(
          onPressed: () => cubit.cancelSubscription(context, item),
          child: Text(context.strings.wantToCancel),
          style: TextButton.styleFrom(
            padding: EdgeInsets.symmetric(vertical: 4),
          ),
        ),
      ],
    );
  }
}

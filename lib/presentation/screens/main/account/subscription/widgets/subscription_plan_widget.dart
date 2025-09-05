import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class SubscriptionPlanWidget extends StatelessWidget {
  const SubscriptionPlanWidget({required this.item});

  final Subscriptions item;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SubscriptionCubit>();

    return Column(
      mainAxisSize: MainAxisSize.min,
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
                  item.details.header,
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
                      item.details.title,
                      style: context.textStyles.textStyle20.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(
                      height: 36,
                      child: Text(
                        item.details.subtitle,
                        style: context.textStyles.textStyle12.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        strutStyle: const StrutStyle(
                          forceStrutHeight: true,
                          height: 1.2,
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      '${Currency.eur.symbol}  ${item.price}',
                      style: context.textStyles.textStyle48.copyWith(
                        fontWeight: FontWeight.w700,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    SizedBox(height: 20),
                    ListView.separated(
                      itemCount: item.details.features.length,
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
                                item.details.features[index],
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
                    ProfileBuilderWidget(
                      builder: (context, data) => ButtonWidget.elevated(
                        text: context.strings.choosePlan,
                        autoResize: false,
                        onPressed: () =>
                            cubit.productPurchase(context, item, data.id),
                      ),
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

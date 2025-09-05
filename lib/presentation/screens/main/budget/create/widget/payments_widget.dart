import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class PaymentsWidget extends StatelessWidget {
  const PaymentsWidget({required this.items, required this.onTap});

  final List<PaymentParam> items;
  final void Function(PaymentParam? item) onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(
              context.strings.payment,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(width: 4),
            InfoIconWidget(
              size: 16,
              tooltip: context.strings.infoBudgetPayment,
            ),
          ],
        ),
        SizedBox(height: 10),
        ContainerWidget(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...items.isNotEmpty
                  ? [
                      ListView.separated(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: items.length,
                        separatorBuilder: (_, _) =>
                            Divider(height: 20, thickness: 1),
                        itemBuilder: (context, index) {
                          return InkWell(
                            splashColor: Colors.transparent,
                            onTap: () => onTap.call(items[index]),
                            child: PaymentItemWidget(
                              item: items[index],
                            ),
                          );
                        },
                      ),
                      SizedBox(height: 16),
                    ]
                  : [],
              TextButton.icon(
                onPressed: () => onTap.call(null),
                label: Text(context.strings.addInstallment),
                icon: Icon(Icons.add_circle_outline),
                style: TextButton.styleFrom(
                  iconSize: 20,
                  foregroundColor: Theme.of(context).primaryColorDark,
                  textStyle: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 10),
      ],
    );
  }
}

class PaymentItemWidget extends StatelessWidget {
  const PaymentItemWidget({required this.item});

  final PaymentParam item;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ThemeIconWidget(icon: AppIcons.icMoney, size: 20),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.title,
              style: context.textStyles.textStyle14.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              item.dueDate?.todMMMYy() ?? '',
              style: context.textStyles.textStyle14.copyWith(
                color: AppColors.cTextLight,
              ),
            ),
          ],
        ),
        Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(
              width: 70,
              child:
                  item.status?.when(
                    paid: () => ColoredLabelWidget(
                      text: context.strings.paid,
                      background: Theme.of(context).primaryColor,
                      foreground: Colors.white,
                    ),
                    pending: () => ColoredLabelWidget(
                      text: context.strings.pending,
                      background: Theme.of(context).primaryColor.withAlpha(150),
                      foreground: Theme.of(context).primaryColorDark,
                    ),
                  ) ??
                  SizedBox.shrink(),
            ),
            SizedBox(height: 6),
            Row(
              children: [
                Text(
                  item.amount.toString(),
                  style: context.textStyles.textStyle12.copyWith(
                    fontWeight: FontWeight.w500,
                    height: 1,
                  ),
                ),
                CurrencyIconWidget(size: 12, color: AppColors.cTextDark),
              ],
            ),
          ],
        ),
        const SizedBox(width: 10),
        Icon(Icons.chevron_right_rounded, color: AppColors.cInputIcon),
      ],
    );
  }
}

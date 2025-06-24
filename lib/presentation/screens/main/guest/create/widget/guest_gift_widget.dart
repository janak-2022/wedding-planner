import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestGiftWidget extends StatelessWidget {
  const GuestGiftWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.giftDetails,
      builder: (BuildContext context, snapshot, Widget? child) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextButton(
              onPressed: () => cubit.giftDetails.value = !snapshot,
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).primaryColorDark,
                textStyle: context.textStyles.textStyle16.copyWith(
                  color: Theme.of(context).primaryColorDark,
                  fontWeight: FontWeight.w700,
                ),
                iconSize: 26,
                padding: EdgeInsets.symmetric(vertical: 5),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(context.strings.gifts),
                  Spacer(),
                  Icon(
                    snapshot ? Icons.expand_less : Icons.expand_more,
                    size: 26,
                  ),
                ],
              ),
            ),
            ...snapshot
                ? [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: InputTextWidget(
                            controller: cubit.giftDescription,
                            hintText: context.strings.description,
                            prefixIcon: Icon(Icons.card_giftcard_outlined),
                            textInputAction: TextInputAction.next,
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: InputTextWidget(
                            controller: cubit.giftValue,
                            hintText: context.strings.value,
                            prefixIcon: CurrencyIconWidget(),
                            textInputAction: TextInputAction.done,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                  ]
                : [],
          ],
        );
      },
    );
  }
}

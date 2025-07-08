import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestGiftWidget extends StatelessWidget {
  const GuestGiftWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();
    
    return LabelSectionWidget(
      title: (_) => context.strings.gifts,
      child: Column(
        children: [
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
        ],
      ),
    );
  }
}

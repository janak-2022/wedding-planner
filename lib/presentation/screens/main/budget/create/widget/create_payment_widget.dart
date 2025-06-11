import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class CreatePaymentWidget extends StatelessWidget {
  const CreatePaymentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10),
          Text(
            context.strings.addPayment,
            style: context.textStyles.textStyle22.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 10),
          // _BudgetTitleWidget(),
          // SizedBox(height: 10),
        ],
      ),
    );
  }
}

class _BudgetTitleWidget extends StatelessWidget {
  const _BudgetTitleWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateExpenseCubit>();

    return InputTextWidget(
      controller: cubit.title,
      hintText: context.strings.title,
      prefixIcon: SvgPicture.asset(AppIcons.icTaskTitle),
      textInputAction: TextInputAction.next,
      validator: (value) {
        return context.validator.validateEmptyField(
          value,
          context.strings.erTitleEmpty,
        );
      },
    );
  }
}

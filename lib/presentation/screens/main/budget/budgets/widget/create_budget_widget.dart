import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class CreateBudgetWidget extends StatefulWidget {
  const CreateBudgetWidget({super.key, this.budget});
  final String? budget;

  @override
  State<CreateBudgetWidget> createState() => _CreateBudgetWidgetState();
}

class _CreateBudgetWidgetState extends State<CreateBudgetWidget> {
  final formKey = GlobalKey<FormState>();

  final name = TextEditingController();

  @override
  void initState() {
    super.initState();
    name.text = widget.budget ?? '';
  }

  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.budget?.isNotEmpty ?? false
                  ? context.strings.editTotalBudget
                  : context.strings.addTotalBudget,
              style: context.textStyles.textStyle22.copyWith(fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 16),
            InputTextWidget(
              controller: name,
              hintText: context.strings.enterAmount,
              prefixIcon: CurrencyIconWidget(),
              textInputAction: TextInputAction.done,
              keyboardType: TextInputType.number,
              autoValidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) => context.validator.validateEmptyField(
                value?.trim(),
                context.strings.erBudgetAmountEmpty,
              ),
            ),
            Spacer(),
            ButtonWidget.elevated(
              text: context.strings.save,
              autoResize: false,
              onPressed: () {
                if (formKey.currentState?.validate() ?? false) {
                  context.pop(int.tryParse(name.text.trim()));
                }
              },
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

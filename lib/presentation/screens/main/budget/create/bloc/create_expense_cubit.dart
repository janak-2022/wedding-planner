import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'create_expense_state.dart';
part 'create_expense_cubit.freezed.dart';

class CreateExpenseCubit extends Cubit<CreateExpenseState> {
  CreateExpenseCubit() : super(const CreateExpenseState.initial());

  final expenseTitle = TextEditingController();
  final budgetAmount = TextEditingController();
  final category = TextEditingController();
  final notes = TextEditingController();
  final type = ValueNotifier<PaymentType?>(null);
  final attachments = ValueNotifier<List<String>>([]);

  final titles = TextEditingController();

  Future<void> navigateToCategoryScreen(BuildContext context) async {
    final result = await CategoriesRoute().push<Category?>(context);
    if (result != null) {
      category.text = result.name;
    }
  }
}

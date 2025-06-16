import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'create_expense_cubit.freezed.dart';
part 'create_expense_state.dart';

class CreateExpenseCubit extends Cubit<CreateExpenseState> {
  CreateExpenseCubit(this._createExpanseUC, this._budgetDetailsUC)
      : super(const CreateExpenseState.initial());

  final expenseTitle = TextEditingController();
  final budgetAmount = TextEditingController();
  final paymentTitle = TextEditingController();
  final category = ValueNotifier<Category?>(null);
  final notes = TextEditingController();
  final type = ValueNotifier<BudgetStatus?>(null);
  final attachments = ValueNotifier<List<String>>([]);
  final titles = TextEditingController();
  final dueDate = ValueNotifier<DateTime?>(null);
  final isLoading = ValueNotifier(false);

  final CreateExpanseUC _createExpanseUC;
  final GetBudgetDetailsUC _budgetDetailsUC;

  Future<void> onSelectCategory(BuildContext context) async {
    final result = await CategoriesRoute().push<Category?>(context);
    if (result != null) {
      category.value = result;
    }
  }

  Future<void> onCreateBudget(BuildContext context) async {
    // if (formKey.currentState?.validate() ?? false) {
    //   if (checklist.value?.id.isNotEmpty ?? false) {
    //     emit(const CreateChecklistState.submit());
    //
    //     final params = _getCheckListParams().copyWith(id: checklist.value?.id);
    //
    //     logger.fine(params.toJson());
    //
    //     (await _updateChecklistUC(params)).fold(
    //           (error) => {
    //         emit(CreateChecklistState.failed()),
    //         error.message.showSnackBar(),
    //       },
    //           (response) {
    //         emit(CreateChecklistState.success());
    //         context.pop(response.data);
    //       },
    //     );
    //   } else {
    emit(const CreateExpenseState.submit());

    (await _createExpanseUC(_getCreateExpenseParams())).fold(
          (error) =>
      {
        emit(CreateExpenseState.failed()),
        error.message.showSnackBar(),
      },
          (response) {
        emit(CreateExpenseState.success());
        context.pop(response.data);
      },
    );
    // }
    //}
  }

  CreateExpenseParam _getCreateExpenseParams() {
    final attachments = this.attachments.value
        .where((e) => e.isLocalFile)
        .map((e) => e)
        .toList();

    return CreateExpenseParam(
        title: expenseTitle.text,
        budgetAllocated: int.parse(budgetAmount.text),
        category: category.value?.id ?? '',
        notes: notes.text,
        status: type.value?.name ?? "",
        attachments: attachments.isNotEmpty ? attachments : null,
        payments: []
    );
  }
}

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'create_expense_cubit.freezed.dart';
part 'create_expense_state.dart';

class CreateExpenseCubit extends Cubit<CreateExpenseState> {
  CreateExpenseCubit(
    this._createExpanseUC,
    this._budgetDetailsUC,
    this._updateBudgetUC,
  ) : super(const CreateExpenseState.initial());

  final CreateExpanseUC _createExpanseUC;
  final GetBudgetDetailsUC _budgetDetailsUC;
  final UpdateBudgetUC _updateBudgetUC;

  final formKey = GlobalKey<FormState>();

  final budget = ValueNotifier<Budget?>(null);

  final title = TextEditingController();
  final amount = TextEditingController();
  final category = ValueNotifier<Category?>(null);
  final notes = TextEditingController();
  final status = ValueNotifier<BudgetStatus?>(null);
  final attachments = ValueNotifier<List<String>>([]);
  final payments = ValueNotifier<List<Payment>>([]);

  void init(BuildContext context) {
    final id = context.getQueryParam(pId);
    if (id.isNotEmpty) {
      budget.value = Budget(id: id);
      _getBudgetDetails(id);
    }
  }

  Future<void> onSelectCategory(BuildContext context) async {
    final result = await CategoriesRoute(
      $extra: category.value,
    ).push<Category?>(context);
    if (result != null) {
      category.value = result;
    }
  }

  Future<void> _getBudgetDetails(String id) async {
    emit(const CreateExpenseState.loading());
    (await _budgetDetailsUC(id)).fold(
      (error) {
        error.message.showSnackBar();
        emit(const CreateExpenseState.failed());
      },
      (response) {
        budget.value = response.data;

        title.text = response.data?.title ?? '';
        amount.text = response.data?.totalPayment.toString() ?? '';
        category.value = response.data?.category;
        notes.text = response.data?.note ?? '';
        status.value = response.data?.status ?? BudgetStatus.paid;
        attachments.value = response.data?.attachments ?? [];

        emit(const CreateExpenseState.success());
      },
    );
  }

  Future<void> onCreateBudget(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      if (budget.value?.id.isNotEmpty ?? false) {
        emit(const CreateExpenseState.submit());

        final params = _getCreateExpenseParams().copyWith(id: budget.value?.id);

        logger.fine(params.toJson());

        (await _updateBudgetUC(params)).fold(
          (error) => {
            emit(CreateExpenseState.failed()),
            error.message.showSnackBar(),
          },
          (response) {
            emit(CreateExpenseState.success());
            context.pop(response.data);
          },
        );
      } else {
        emit(const CreateExpenseState.submit());

        (await _createExpanseUC(_getCreateExpenseParams())).fold(
          (error) => {
            emit(CreateExpenseState.failed()),
            error.message.showSnackBar(),
          },
          (response) {
            emit(CreateExpenseState.success());
            context.pop(response.data);
          },
        );
      }
    }
  }

  CreateExpenseParam _getCreateExpenseParams() {
    final attachments = this.attachments.value
        .where((e) => e.isLocalFile)
        .map((e) => e)
        .toList();

    final payments = this.payments.value
        .where((p) => p.title.isNotEmpty && p.amount > 0)
        .map(
          (p) => Payment(
            id: p.id,
            // keep if exists
            title: p.title,
            amount: p.amount,
            dueDate: p.dueDate,
            status: p.status,
          ),
        )
        .toList();

    return CreateExpenseParam(
      title: title.text,
      budgetAllocated: int.parse(amount.text),
      category: category.value?.id ?? '',
      notes: notes.text,
      status: status.value?.name ?? "",
      attachments: attachments.isNotEmpty ? attachments : null,
      payments: payments.isNotEmpty ? payments : null,
    );
  }

  Future<void> showCreatePaymentAlert(
    BuildContext context, {
    Payment? item,
  }) async {
    final result = await showFixedHeightBottomSheetDialog<Payment>(
      context,
      fixedHeight: 500,
      child: CreatePaymentWidget(payment: item),
    );

    if (result != null) {
      final items = [...payments.value];
      if (items.any((e) => e.id == result.id)) {
        items.updateWhere((e) => e.id == result.id, result);
      } else {
        items.add(result);
      }
      payments.value = items;
    }
  }
}

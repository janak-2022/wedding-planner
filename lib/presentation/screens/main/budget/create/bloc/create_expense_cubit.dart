import 'package:bloc/bloc.dart';
import 'package:collection/collection.dart';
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
    this._deleteAttachmentUC,
  ) : super(const CreateExpenseState.initial());

  final CreateExpanseUC _createExpanseUC;
  final GetBudgetDetailsUC _budgetDetailsUC;
  final UpdateBudgetUC _updateBudgetUC;
  final DeleteAttachmentUC _deleteAttachmentUC;

  final formKey = GlobalKey<FormState>();

  final budget = ValueNotifier<Budget?>(null);

  final title = TextEditingController();
  final amount = TextEditingController();
  final category = ValueNotifier<Category?>(null);
  final notes = TextEditingController();
  final status = ValueNotifier<BudgetStatus?>(null);
  final attachments = ValueNotifier<List<String>>([]);
  final payments = ValueNotifier<List<PaymentParam>>([]);

  //final paymentParam = ValueNotifier<List<PaymentParam>>([]);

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
        amount.text = response.data?.budgetAllocated.toString() ?? '';
        category.value = response.data?.category;
        notes.text = response.data?.notes ?? '';
        status.value = response.data?.status ?? BudgetStatus.paid;
        attachments.value = response.data?.attachments ?? [];

        final payments = response.data?.payments.map((e) {
          return e.toPaymentParams();
        }).toList();

        this.payments.value = payments ?? [];

        emit(const CreateExpenseState.success());
      },
    );
  }

  Future<void> onCreateBudget(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      if (budget.value?.id.isNotEmpty ?? false) {
        emit(const CreateExpenseState.submit());

        final params = _getCreateExpenseParams().copyWith(id: budget.value?.id);

        logger.fine(params);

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

    final payments = this.payments.value.map((element) {
      final exist = budget.value?.payments.any((e) => e.id == element.id);
      return (exist ?? false) ? element : element.copyWith(id: null);
    }).toList();

    return CreateExpenseParam(
      title: title.text,
      budgetAllocated: double.parse(amount.text),
      category: category.value?.id ?? '',
      notes: notes.text,
      status: status.value?.name ?? '',
      attachments: attachments.isNotEmpty ? attachments : null,
      payments: payments.isNotEmpty ? payments : null,
    );
  }

  Future<void> showCreatePaymentAlert(
    BuildContext context, {
    PaymentParam? item,
  }) async {
    final result = await showFixedHeightBottomSheetDialog<PaymentParam>(
      context,
      fixedHeight: 500,
      child: CreatePaymentWidget(payment: item),
    );

    if (result != null) {
      final items = [...payments.value];
      if (result.deleted) {
        items.removeWhere((e) => e.id == result.id);
      } else {
        if (items.any((e) => e.id == result.id)) {
          items.updateWhere((e) => e.id == result.id, result);
        } else {
          items.add(result);
        }
      }
      payments.value = items;
    }
  }

  Future<void> onDeleteAttachment(BuildContext context, String value) async {
    LoadingDialog(context).show();

    (await _deleteAttachmentUC(value)).fold(
      (error) => LoadingDialog(context).hide(),
      (response) {
        LoadingDialog(context).hide();
        final item = attachments.value.firstWhereOrNull((e) => e == value);
        if (item != null && item == value) {
          attachments.value = [...attachments.value]..remove(item);
        }
      },
    );
  }
}

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'create_expense_cubit.freezed.dart';
part 'create_expense_state.dart';

class CreateExpenseCubit extends Cubit<CreateExpenseState> {
  CreateExpenseCubit(
    this._getSuppliersUC,
    this._createBudgetUC,
    this._updateBudgetUC,
    this._deleteBudgetUC,
    this._budgetDetailsUC,
    this._deleteAttachmentUC,
  ) : super(const CreateExpenseState.initial());

  final GetSuppliersUC _getSuppliersUC;
  final CreateBudgetUC _createBudgetUC;
  final UpdateBudgetUC _updateBudgetUC;
  final DeleteBudgetUC _deleteBudgetUC;
  final GetBudgetDetailsUC _budgetDetailsUC;
  final DeleteAttachmentUC _deleteAttachmentUC;

  final formKey = GlobalKey<FormState>();

  final budget = ValueNotifier<Budget?>(null);
  final supplier = ValueNotifier<Supplier?>(null);

  final title = TextEditingController();
  final amount = TextEditingController();
  final category = ValueNotifier<Category?>(null);
  final notes = TextEditingController();
  final status = ValueNotifier<BudgetStatus>(BudgetStatus.planning);
  final attachments = ValueNotifier<List<String>>([]);
  final payments = ValueNotifier<List<PaymentParam>>([]);

  void init(BuildContext context) {
    final id = context.getQueryParam(pId);
    final title = context.getQueryParam(pTitle);
    if (id.isNotEmpty) {
      budget.value = Budget(id: id, title: title);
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
        status.value = response.data?.status ?? BudgetStatus.planning;
        attachments.value = response.data?.attachments ?? [];

        final payments = response.data?.payments.map((e) {
          return e.toPaymentParams();
        }).toList();

        this.payments.value = payments ?? [];
        this.supplier.value = response.data?.supplier;

        emit(const CreateExpenseState.success());
      },
    );
  }

  Future<void> onCreateBudget(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      if (budget.value?.id.isNotEmpty ?? false) {
        emit(const CreateExpenseState.submit());

        final params = _getCreateExpenseParams().copyWith(id: budget.value?.id);

        (await _updateBudgetUC(params)).fold(
          (error) {
            emit(CreateExpenseState.failed());
            error.message.showSnackBar();
          },
          (response) {
            emit(CreateExpenseState.success());
            context.pop(response.data);
          },
        );
      } else {
        emit(const CreateExpenseState.submit());

        (await _createBudgetUC(_getCreateExpenseParams())).fold(
          (error) {
            emit(CreateExpenseState.failed());
            error.message.showSnackBar();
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
    final images = this.attachments.value
        .where((e) => e.isLocalFile)
        .where((e) => e.isImageFile())
        .map((e) => e)
        .toList();

    final documents = this.attachments.value
        .where((e) => e.isLocalFile)
        .where((e) => e.isPdfFile())
        .map((e) => e)
        .toList();

    final payments = this.payments.value.map((element) {
      final exist = budget.value?.payments.any((e) => e.id == element.id);
      return (exist ?? false) ? element : element.copyWith(id: null);
    }).toList();

    return CreateExpenseParam(
      title: title.text.trim(),
      budgetAllocated: int.parse(amount.text.trim()),
      category: category.value?.id ?? '',
      notes: notes.text.trim(),
      status: status.value.name,
      attachments: images.isNotEmpty ? images : null,
      documents: documents.isNotEmpty ? documents : null,
      payments: payments.isNotEmpty ? payments : null,
      supplier: supplier.value?.id,
    );
  }

  Future<void> showCreatePaymentAlert(
    BuildContext context, {
    BudgetStatus? status,
    PaymentParam? item,
  }) async {
    final title = item != null
        ? item.title
        : '${context.strings.payment} ${this.payments.value.length + 1}';

    final result = await showFixedHeightBottomSheetDialog<PaymentParam>(
      context,
      fixedHeight: 500,
      child: CreatePaymentWidget(title: title, payment: item, status: status),
    );

    if (result != null) {
      final items = [...payments.value];
      if (result.deleted) {
        final exist = budget.value?.payments.any((e) => e.id == result.id);
        if (exist ?? false) {
          onDeleteBudget(context, result.id);
        } else {
          items.removeWhere((e) => e.id == result.id);
        }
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

  Future<void> onDeleteBudget(BuildContext context, String? id) async {
    LoadingDialog(context).show();
    (await _deleteBudgetUC(id ?? '')).fold(
      (error) {
        LoadingDialog(context).hide();
      },
      (response) {
        LoadingDialog(context).hide();
        final item = payments.value.firstWhereOrNull((e) => e.id == id);
        if (item != null && item.id == id) {
          payments.value = [...payments.value]..remove(item);
        } else if (id == budget.value?.id) {
          context.pop(budget.value);
        }
      },
    );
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

  Future<void> onLinkSupplier(BuildContext context) async {
    if (supplier.value != null) {
      context.read<ThemeCubit>().changeTheme(ThemeType.orange);
      final id = this.supplier.value?.id;
      final result = await CreateSupplierRoute(id: id).push<Supplier>(context);
      context.read<ThemeCubit>().changeTheme(ThemeType.pink);
      if (result != null) {
        this.supplier.value = result;
      }
    } else {
      final result = await showSupplierLinkAlert(context);
      if (result == true) {
        final supplier = await showSelectSupplierAlert(
          context,
          _getSuppliersUC,
        );
        if (supplier != null) {
          this.supplier.value = supplier;
        }
      } else if (result == false) {
        context.read<ThemeCubit>().changeTheme(ThemeType.orange);
        final supplier = await CreateSupplierRoute().push<Supplier>(context);
        context.read<ThemeCubit>().changeTheme(ThemeType.pink);
        if (supplier != null) {
          this.supplier.value = supplier;
        }
      }
    }
  }
}

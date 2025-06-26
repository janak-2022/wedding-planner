import 'package:bloc/bloc.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'create_supplier_cubit.freezed.dart';
part 'create_supplier_state.dart';

class CreateSupplierCubit extends Cubit<CreateSupplierState> {
  CreateSupplierCubit(
    this._getSupplierUC,
    this._createSupplierUC,
    this._updateSupplierUC,
    this._deleteSupplierUC,
    this._deleteAttachmentUC,
  ) : super(const CreateSupplierState.initial());

  final GetSupplierUC _getSupplierUC;
  final CreateSupplierUC _createSupplierUC;
  final UpdateSupplierUC _updateSupplierUC;
  final DeleteSupplierUC _deleteSupplierUC;
  final DeleteAttachmentUC _deleteAttachmentUC;

  final formKey = GlobalKey<FormState>();

  final supplier = ValueNotifier<Supplier?>(null);

  final name = TextEditingController();
  final category = ValueNotifier<Category?>(null);
  final notes = TextEditingController();
  final mobile = MobileController();
  final email = TextEditingController();
  final address = TextEditingController();
  final socialMedia = ValueNotifier<String?>(null);
  final website = TextEditingController();
  final favourite = ValueNotifier(false);
  final rating = ValueNotifier<double>(0);
  final status = ValueNotifier<SupplierStatus?>(null);
  final attachments = ValueNotifier<List<String>>([]);
  final payments = ValueNotifier<List<PaymentParam>>([]);

  void init(BuildContext context) {
    final id = context.getQueryParam(pId);
    if (id.isNotEmpty) {
      supplier.value = Supplier(id: id);
      _getSupplierDetails(id);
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

  Future<void> _getSupplierDetails(String id) async {
    emit(const CreateSupplierState.loading());
    (await _getSupplierUC(id)).fold(
      (error) {
        error.message.showSnackBar();
        emit(const CreateSupplierState.failed());
      },
      (response) {
        supplier.value = response.data;
        emit(const CreateSupplierState.success());
      },
    );
  }

  Future<void> onCreateSupplier(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {}
  }

  Future<void> onDeleteSupplier(BuildContext context) async {
    final result = await showDeleteConfirmationDialog(
      context,
      message: context.strings.deleteTaskMessage,
    );
    if (result == true) {
      LoadingDialog(context).show();
      (await _deleteSupplierUC(supplier.value?.id ?? '')).fold(
        (error) => LoadingDialog(context).hide(),
        (response) {
          LoadingDialog(context).hide();
          context.pop(supplier.value);
        },
      );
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

  Future<void> onLinkBudget(BuildContext context) async {
    final result = await showBudgetLinkAlert(context);
    if(result == true){
      final budget = await showSelectBudgetAlert(context);
    }
  }
}

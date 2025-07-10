import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'create_supplier_cubit.freezed.dart';
part 'create_supplier_state.dart';

class CreateSupplierCubit extends Cubit<CreateSupplierState> {
  CreateSupplierCubit(
    this._getBudgetsUC,
    this._updateBudgetUC,
    this._deleteBudgetUC,
    this._getSupplierUC,
    this._createSupplierUC,
    this._updateSupplierUC,
    this._deleteSupplierUC,
    this._deleteAttachmentUC,
  ) : super(const CreateSupplierState.initial());

  final GetBudgetsUC _getBudgetsUC;
  final UpdateBudgetUC _updateBudgetUC;
  final DeleteBudgetUC _deleteBudgetUC;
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
  final amount = TextEditingController();
  final mobile = MobileController();
  final email = TextEditingController();
  final address = TextEditingController();
  final socialMediaType = ValueNotifier<String?>(null);
  final socialMediaLink = TextEditingController();
  final website = TextEditingController();
  final favourite = ValueNotifier(false);
  final rating = ValueNotifier<double>(0);
  final status = ValueNotifier<SupplierStatus?>(null);

  final budget = ValueNotifier<Budget?>(null);
  final attachments = ValueNotifier<List<String>>([]);
  final payments = ValueNotifier<List<PaymentParam>>([]);

  void init(BuildContext context) {
    final id = context.getQueryParam(pId);
    if (id.isNotEmpty) {
      supplier.value = Supplier(id: id);
      _getSupplierDetails(id);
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

        name.text = response.data?.fullName ?? '';
        category.value = response.data?.category;
        notes.text = response.data?.notes ?? '';
        amount.text = '${response.data?.amount ?? ''}';

        if (response.data?.countryDialCode.isNotEmpty ?? false) {
          mobile.dialCode = response.data?.countryDialCode ?? '';
        } else {
          mobile.updateCountry(country: CountryItem.defaultCountry());
        }

        mobile.text = response.data?.phone ?? '';
        email.text = response.data?.email ?? '';
        address.text = response.data?.address ?? '';
        socialMediaType.value = response.data?.socialMedia.firstOrNull?.name;
        socialMediaLink.text =
            response.data?.socialMedia.firstOrNull?.link ?? '';
        website.text = response.data?.website ?? '';
        favourite.value = response.data?.isFavorite ?? false;
        rating.value = ratingToJson(
          response.data?.rating ?? Rating.none,
        ).toDouble();
        status.value = response.data?.status;
        budget.value = response.data?.budget;
        attachments.value = response.data?.attachments ?? [];
        payments.value = response.data?.budget?.paymentParams ?? [];

        emit(const CreateSupplierState.success());
      },
    );
  }

  SocialMedia? getValidSocialMedia(String? type, String linkText) {
    final trimmedType = type?.trim();
    final trimmedLink = linkText.trim();

    if ((trimmedType?.isNotEmpty ?? false) && trimmedLink.isNotEmpty) {
      return SocialMedia(name: trimmedType!, link: trimmedLink);
    }

    return null;
  }

  SupplierParams _getCreateSupplierParams() {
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

    final socialMedia = getValidSocialMedia(
      socialMediaType.value,
      socialMediaLink.text.trim(),
    );

    return SupplierParams(
      name: name.text.trim(),
      category: category.value?.id ?? '',
      notes: notes.text.trim(),
      amount: int.tryParse(amount.text.trim()),
      countryDialCode: mobile.plusDialCode,
      phone: mobile.mobileNumber,
      email: email.text.trim(),
      address: address.text.trim(),
      socialMedia: socialMedia != null ? [socialMedia] : null,
      website: website.text.trim(),
      isFavorite: favourite.value,
      status: status.value?.name ?? '',
      rating: rating.value.toInt(),
      attachments: images.isNotEmpty ? images : null,
      documents: documents.isNotEmpty ? documents : null,
      budget: budget.value?.id,
    );
  }

  Future<void> onCreateSupplier(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      if (supplier.value?.id.isNotEmpty ?? false) {
        emit(const CreateSupplierState.submit());

        final params = _getCreateSupplierParams().copyWith(
          id: supplier.value?.id,
        );

        (await _updateSupplierUC(params)).fold(
          (error) {
            emit(CreateSupplierState.failed());
            error.message.showSnackBar();
          },
          (response) {
            emit(CreateSupplierState.success());
            context.pop(response.data);
          },
        );
      } else {
        emit(const CreateSupplierState.submit());

        (await _createSupplierUC(_getCreateSupplierParams())).fold(
          (error) {
            emit(CreateSupplierState.failed());
            error.message.showSnackBar();
          },
          (response) {
            emit(CreateSupplierState.success());
            context.pop(response.data);
          },
        );
      }
    }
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
    if (budget.value != null) {
      context.read<ThemeCubit>().changeTheme(ThemeType.pink);
      final result = await CreateExpenseRoute(
        id: budget.value?.id,
        title: budget.value?.title,
      ).push<Budget>(context);
      context.read<ThemeCubit>().changeTheme(ThemeType.orange);
      if (result != null) {
        budget.value = result;
        payments.value = result.paymentParams;
      }
    } else {
      final result = await showBudgetLinkAlert(context);
      if (result == true) {
        final budget = await showSelectBudgetAlert(context, _getBudgetsUC);
        if (budget != null) {
          this.budget.value = budget;
          this.payments.value = budget.paymentParams;
        }
      } else if (result == false) {
        context.read<ThemeCubit>().changeTheme(ThemeType.pink);
        final budget = await CreateExpenseRoute().push<Budget>(context);
        context.read<ThemeCubit>().changeTheme(ThemeType.orange);
        if (budget != null) {
          this.budget.value = budget;
          this.payments.value = budget.paymentParams;
        }
      }
    }
  }

  Future<void> showCreatePaymentAlert(
    BuildContext context, {
    PaymentParam? item,
  }) async {
    final title = item != null
        ? item.title
        : '${context.strings.payment} ${this.payments.value.length + 1}';

    final result = await showFixedHeightBottomSheetDialog<PaymentParam>(
      context,
      fixedHeight: 500,
      child: CreatePaymentWidget(
        title: title,
        payment: item,
        status: budget.value?.status,
      ),
    );

    if (result != null) {
      final exist = budget.value?.payments.any((e) => e.id == result.id);
      if (result.deleted && (exist ?? false)) {
        LoadingDialog(context).show();
        (await _deleteBudgetUC(result.id ?? '')).fold(
          (error) => LoadingDialog(context).hide(),
          (response) {
            final payments = [...budget.value?.payments ?? []];
            payments.removeWhere((e) => e.id == result.id);
            this.budget.value = budget.value?.copyWith(payments: [...payments]);
            this.payments.value = this.budget.value?.paymentParams ?? [];
            LoadingDialog(context).hide();
          },
        );
      } else {
        final items = [...this.payments.value];
        if (items.any((e) => e.id == result.id)) {
          items.updateWhere((e) => e.id == result.id, result);
        } else {
          items.add(result);
        }
        this.payments.value = items;
        _onUpdateBudget(context);
      }
    }
  }

  Future<void> _onUpdateBudget(BuildContext context) async {
    LoadingDialog(context).show();

    final payments = this.payments.value.map((element) {
      final exist = budget.value?.payments.any((e) => e.id == element.id);
      return (exist ?? false) ? element : element.copyWith(id: null);
    }).toList();

    final params = budget.value?.toParams().copyWith(
      attachments: null,
      payments: payments.isNotEmpty ? payments : null,
    );

    (await _updateBudgetUC(params ?? CreateExpenseParam())).fold(
      (error) {
        LoadingDialog(context).hide();
        error.message.showSnackBar();
      },
      (response) {
        this.budget.value = response.data;
        LoadingDialog(context).hide();
      },
    );
  }
}

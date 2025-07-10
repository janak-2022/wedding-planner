import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

Future<bool?> showSupplierLinkAlert(BuildContext context) async {
  return await showCustomDialog<bool>(
    context,
    icon: AppIcons.icSupplierInactive,
    title: context.strings.linkToSupplier,
    message: context.strings.linkToSupplierConfirmationMessage,
    actions: Column(
      children: [
        ButtonWidget.elevated(
          text: context.strings.yesMergeWithExisting,
          autoResize: false,
          onPressed: () => context.pop(true),
        ),
        SizedBox(height: 16),
        ButtonWidget.outline(
          text: context.strings.noCreateNewSupplier,
          autoResize: false,
          onPressed: () => context.pop(false),
        ),
      ],
    ),
  );
}

Future<Supplier?> showSelectSupplierAlert(
  BuildContext context,
  GetSuppliersUC getSuppliersUC,
) async {
  return await showCustomDialog<Supplier>(
    context,
    icon: AppIcons.icSupplierInactive,
    title: context.strings.supplier,
    message: context.strings.linkToSupplierMessage,
    actions: _SelectSupplierAlertWidget(getSuppliersUC: getSuppliersUC),
  );
}

class _SelectSupplierAlertWidget extends StatefulWidget {
  const _SelectSupplierAlertWidget({required this.getSuppliersUC});

  final GetSuppliersUC getSuppliersUC;

  @override
  State<_SelectSupplierAlertWidget> createState() =>
      _SelectSupplierAlertWidgetState();
}

class _SelectSupplierAlertWidgetState
    extends State<_SelectSupplierAlertWidget> {
  final loading = ValueNotifier(false);
  final suppliers = ValueNotifier<List<Supplier>>([]);
  final selected = ValueNotifier<Supplier?>(null);
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _getBudgets();
  }

  Future<void> _getBudgets() async {
    loading.value = true;
    (await widget.getSuppliersUC(PaginationParams())).fold(
      (error) => loading.value = false,
      (response) {
        suppliers.value = response;
        loading.value = false;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: loading,
      builder: (context, isLoading, _) {
        if (isLoading) {
          return const SizedBox(
            height: 100,
            child: Center(child: LoadingWidget()),
          );
        }

        return Column(
          children: [
            ValueListenableBuilder<List<Supplier>>(
              valueListenable: suppliers,
              builder: (context, supplierList, _) {
                return ValueListenableBuilder<Supplier?>(
                  valueListenable: selected,
                  builder: (context, value, _) {
                    return Form(
                      key: formKey,
                      child: CustomFormDropdownButton2<Supplier>(
                        hint: context.strings.selectYourBudget,
                        value: value,
                        dropdownItems: supplierList,
                        onChanged: (item) => selected.value = item,
                        itemHeight: 50,
                        validator: (item) => item == null
                            ? context.strings.erSelectBudget
                            : null,
                        itemBuilder: (item, index) {
                          return _SupplierItemWidget(
                            item: item,
                            selected: value?.id == item.id,
                          );
                        },
                        selectedItemBuilder: (item, index) {
                          return Row(
                            children: [
                              Text(
                                item.fullName,
                                style: context.textStyles.textStyle16,
                              ),
                            ],
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 20),
            ButtonWidget.elevated(
              text: context.strings.save,
              autoResize: false,
              onPressed: () {
                if (formKey.currentState?.validate() ?? false) {
                  context.pop(selected.value);
                }
              },
            ),
          ],
        );
      },
    );
  }
}

class _SupplierItemWidget extends StatelessWidget {
  const _SupplierItemWidget({required this.item, required this.selected});

  final Supplier item;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          item.fullName,
          style: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w600,
            color: selected ? AppColors.cTextDark : AppColors.cTextLight,
            height: 1,
          ),
        ),
        SizedBox(height: 6),
        Text(
          item.category?.name ?? '-',
          style: context.textStyles.textStyle12.copyWith(
            fontWeight: FontWeight.w500,
            color: selected ? AppColors.cTextDark : AppColors.cTextLight,
            height: 1,
          ),
        ),
      ],
    );
  }
}

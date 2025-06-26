import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'supplier_cubit.freezed.dart';
part 'supplier_state.dart';

class SupplierCubit extends Cubit<SupplierState> {
  SupplierCubit(
    this._moveSuppliersUC,
    this._deleteSuppliersUC,
    this._getCountsUC,
    this._exportUC,
  ) : super(const SupplierState.initial());

  final MoveSuppliersUC _moveSuppliersUC;
  final DeleteSuppliersUC _deleteSuppliersUC;
  final GetCountsUC _getCountsUC;
  final ExportUC _exportUC;

  final tab = ValueNotifier(SupplierTabs.status);
  final filter = ValueNotifier(SupplierFilterData());
  final selection = ValueNotifier(false);
  final count = ValueNotifier(0);

  final statusRefreshKey = GlobalKey<RefreshIndicatorState>();
  final categoryRefreshKey = GlobalKey<RefreshIndicatorState>();
  final favouriteRefreshKey = GlobalKey<RefreshIndicatorState>();

  final counts = ValueNotifier(CountsData());
  final status = ValueNotifier<List<SupplierGroup>>([]);
  final categories = ValueNotifier<List<SupplierGroup>>([]);
  final favourites = ValueNotifier<List<SupplierGroup>>([]);

  void onUpdateCounter() => count.value = getSupplierIds().length;

  void onRefresh() {
    statusRefreshKey.currentState?.show();
    categoryRefreshKey.currentState?.show();
    favouriteRefreshKey.currentState?.show();
  }

  Future<void> onCreateSupplierTap(BuildContext context, {String? id}) async {
    final result = await CreateSupplierRoute(id: id).push<Supplier>(context);
    if (result != null) {
      onRefresh();
    }
  }

  Future<void> openSortFilterDialog(BuildContext context) async {
    final result = await showFixedHeightBottomSheetDialog<SupplierFilterData>(
      context,
      child: SupplierSortFilterWidget(data: filter.value),
      isDraggable: true,
      fixedHeight: MediaQuery.of(context).size.height * 0.9,
    );

    if (result != null) {
      filter.value = result;
      onRefresh();
    }
  }

  void getSuppliers({required SupplierTabs tab}) {}

  void onClearSelection() {
    MoveDeleteAlertManager.instance.close();

    selection.value = false;

    status.value = status.value.map((e) {
      return e.toggleSelection(false);
    }).toList();

    categories.value = categories.value.map((e) {
      return e.toggleSelection(false);
    }).toList();

    favourites.value = favourites.value.map((e) {
      return e.toggleSelection(false);
    }).toList();

    onUpdateCounter();
  }

  List<String> getSupplierIds() {
    if (tab.value == SupplierTabs.status) {
      return status.value
          .expand((e) => e.suppliers)
          .where((e) => e.selected)
          .map((e) => e.id)
          .toList();
    } else if (tab.value == SupplierTabs.category) {
      return categories.value
          .expand((e) => e.suppliers)
          .where((e) => e.selected)
          .map((e) => e.id)
          .toList();
    } else if (tab.value == SupplierTabs.favorites) {
      return favourites.value
          .expand((e) => e.suppliers)
          .where((e) => e.selected)
          .map((e) => e.id)
          .toList();
    }
    return [];
  }

  Future<void> onMoveSuppliers(BuildContext context) async {
    final result = await showMoveSupplierDialog(context, tab.value);

    if (result != null) {
      LoadingDialog(context).show();

      final params = MoveDeleteParams(
        suppliers: getSupplierIds(),
        field: tab.value.toJson(),
        value: result,
      );

      (await _moveSuppliersUC(params)).fold(
        (error) {
          error.message.showSnackBar();
          LoadingDialog(context).hide();
        },
        (response) {
          LoadingDialog(context).hide();
          onClearSelection();
          onRefresh();
        },
      );
    }
  }

  Future<void> onDeleteSuppliers(BuildContext context) async {
    final result = await showDeleteConfirmationDialog(
      context,
      message: context.strings.deleteSupplierMessage,
    );

    if (result == true) {
      LoadingDialog(context).show();

      final params = MoveDeleteParams(budgets: getSupplierIds());

      (await _deleteSuppliersUC(params)).fold(
        (error) {
          error.message.showSnackBar();
          LoadingDialog(context).hide();
        },
        (response) {
          LoadingDialog(context).hide();
          onClearSelection();
          onRefresh();
        },
      );
    }
  }

  Future<void> onExportSuppliers(
    BuildContext context,
    FileType fileType,
  ) async {
    LoadingDialog(context).show();

    final params = ExportParams(exportType: SegmentType.supplier, type: fileType);

    (await _exportUC(params)).fold(
      (error) {
        error.message.showSnackBar();
        LoadingDialog(context).hide();
      },
      (response) async {
        LoadingDialog(context).hide();

        final result = await showDownloadAlert(
          context,
          filePath: response.filePath,
          fileName: response.getFileName(SegmentType.supplier.name),
        );

        if (result?.isNotEmpty ?? false) {
          ShareHelper().shareFile(context, context.strings.suppliersExported, result ?? '');
        }
      },
    );
  }
}

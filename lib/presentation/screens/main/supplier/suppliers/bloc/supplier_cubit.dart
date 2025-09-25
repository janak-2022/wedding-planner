import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'supplier_cubit.freezed.dart';
part 'supplier_state.dart';

class SupplierCubit extends Cubit<SupplierState> {
  SupplierCubit(
    this._getSuppliersUC,
    this._moveSuppliersUC,
    this._deleteSuppliersUC,
    this._getCountsUC,
    this._exportUC,
  ) : super(const SupplierState.initial());

  final GetSupplierGroupsUC _getSuppliersUC;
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
  final favourites = ValueNotifier<List<Supplier>>([]);

  void onUpdateCounter() => count.value = getSupplierIds().length;

  void onRefresh() {
    statusRefreshKey.currentState?.show();
    categoryRefreshKey.currentState?.show();
    favouriteRefreshKey.currentState?.show();
  }

  void init() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final checks = {
        SupplierTabs.status: status.value,
        SupplierTabs.category: categories.value,
        SupplierTabs.favorite: favourites.value,
      };

      for (final entry in checks.entries.where((e) => e.value.isEmpty)) {
        getSuppliers(tab: entry.key);
      }
    });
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

  Future<void> getSuppliers({
    required SupplierTabs? tab,
    bool refresh = false,
  }) async {
    if (refresh) {
      emit(const SupplierState.refresh());
    } else {
      emit(const SupplierState.loading());
    }

    final params = PaginationParams(
      groupBy: (tab ?? this.tab.value).toJson(),
      sortBy: filter.value.getSortBy(),
      sort: filter.value.getSort(),
      status: filter.value.status?.toJson(),
      category: filter.value.category?.id,
      rating: filter.value.rating,
      priceRange: filter.value.price,
      payments: filter.value.payment?.name,
    );

    counts.value = await _getCountsUC.getSupplierCounts();

    (await _getSuppliersUC(params)).fold(
      (error) => emit(SupplierState.failed(error.message)),
      (response) {
        if (tab == SupplierTabs.status) {
          _onUpdateStatus(response);
        } else if (tab == SupplierTabs.category) {
          categories.value = response;
        } else if (tab == SupplierTabs.favorite) {
          favourites.value = response.expand((e) => e.suppliers).toList();
        }

        emit(SupplierState.success());
      },
    );
  }

  void _onUpdateStatus(List<SupplierGroup> items) {
    if (filter.value.status == null) {
      final budgets = SupplierStatus.values.map((e) {
        return SupplierGroup(groupName: e.toJson());
      }).toList();

      status.value = budgets.map((defaultItem) {
        final item = items.firstWhere(
          (e) => e.groupName == defaultItem.groupName,
          orElse: () => defaultItem,
        );

        return item.groupName == defaultItem.groupName ? item : defaultItem;
      }).toList();
    } else {
      status.value = items;
    }
  }

  void onClearSelection() {
    MoveDeleteAlertManager.instance.close();

    selection.value = false;

    status.value = status.value.map((e) {
      return e.toggleSelection(false);
    }).toList();

    categories.value = categories.value.map((e) {
      return e.toggleSelection(false);
    }).toList();

    favourites.value = favourites.value.map((budget) {
      return budget.copyWith(selected: false);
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
    } else if (tab.value == SupplierTabs.favorite) {
      return favourites.value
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

    final params = ExportParams(
      exportType: SegmentType.supplier,
      type: fileType,
    );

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
          ShareHelper.instance.shareFile(
            context.strings.suppliersExported,
            result ?? '',
          );
        }
      },
    );
  }
}

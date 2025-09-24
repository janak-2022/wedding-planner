import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'budget_cubit.freezed.dart';

part 'budget_state.dart';

class BudgetCubit extends Cubit<BudgetState> {
  BudgetCubit(
    this._updateWeddingUC,
    this._getBudgetsUC,
    this._moveBudgetsUC,
    this._deleteBudgetsUC,
    this._getCountsUC,
    this._exportUC,
  ) : super(const BudgetState.initial());

  final UpdateWeddingUC _updateWeddingUC;
  final GetBudgetGroupsUC _getBudgetsUC;
  final MoveBudgetsUC _moveBudgetsUC;
  final DeleteBudgetsUC _deleteBudgetsUC;
  final GetCountsUC _getCountsUC;
  final ExportUC _exportUC;

  final tab = ValueNotifier(BudgetTabs.status);
  final filter = ValueNotifier(BudgetFilterData());
  final selection = ValueNotifier(false);
  final count = ValueNotifier(0);

  final statusRefreshKey = GlobalKey<RefreshIndicatorState>();
  final dateRefreshKey = GlobalKey<RefreshIndicatorState>();
  final categoryRefreshKey = GlobalKey<RefreshIndicatorState>();

  final counts = ValueNotifier(CountsData());
  final status = ValueNotifier<List<BudgetGroup>>([]);
  final dates = ValueNotifier<List<BudgetGroup>>([]);
  final categories = ValueNotifier<List<BudgetGroup>>([]);

  void onUpdateCounter() => count.value = getBudgetIds().length;

  void init() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final checks = {
        BudgetTabs.status: status.value,
        BudgetTabs.date: dates.value,
        BudgetTabs.category: categories.value,
      };

      for (final entry in checks.entries.where((e) => e.value.isEmpty)) {
        getBudgets(tab: entry.key);
      }
    });
  }

  void onRefresh() {
    statusRefreshKey.currentState?.show();
    dateRefreshKey.currentState?.show();
    categoryRefreshKey.currentState?.show();
  }

  Future<void> onCreateBudget(
    BuildContext context, {
    String? id,
    String? title,
  }) async {
    final result = await CreateExpenseRoute(
      id: id,
      title: title,
    ).push<Budget>(context);
    if (result != null) {
      onRefresh();
    }
  }

  Future<void> onUpdateBudget(BuildContext context, int? budget) async {
    final result = await showCreateBudgetAlert(
      context,
      budget: budget.toString(),
    );

    if (result != null) {
      LoadingDialog(context).show();
      (await _updateWeddingUC(WeddingParams(budget: result))).fold(
        (error) => LoadingDialog(context).hide(),
        (response) {
          LoadingDialog(context).hide();
          counts.value = counts.value.copyWith(total: result);
          context.read<ProfileCubit>().initProfile();
        },
      );
    }
  }

  Future<void> getBudgets({BudgetTabs? tab, bool refresh = false}) async {
    if (refresh) {
      emit(const BudgetState.refresh());
    } else {
      emit(const BudgetState.loading());
    }

    final params = PaginationParams(
      groupBy: (tab ?? this.tab.value).toJson(),
      sortBy: filter.value.getSortBy(),
      sort: filter.value.getSort(),
      status: filter.value.status?.toJson(),
      category: filter.value.category?.id,
      priceRange: filter.value.price,
      startDate: filter.value.startDate?.toIso8601String(),
      endDate: filter.value.endDate?.toIso8601String(),
      dueDate: filter.value.dueDate?.name,
    );

    counts.value = await _getCountsUC.getBudgetCounts();

    (await _getBudgetsUC(params)).fold(
      (error) => emit(BudgetState.failed(error.message)),
      (response) {
        if (tab == BudgetTabs.status) {
          _onUpdateStatus(response);
        } else if (tab == BudgetTabs.date) {
          dates.value = response;
        } else if (tab == BudgetTabs.category) {
          categories.value = response;
        }

        emit(BudgetState.success());
      },
    );
  }

  void _onUpdateStatus(List<BudgetGroup> items) {
    if (filter.value.status == null) {
      final budgets = BudgetStatus.values.map((e) {
        return BudgetGroup(groupName: e.toJson());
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
    selection.value = false;

    status.value = status.value.map((e) {
      return e.toggleSelection(false);
    }).toList();

    dates.value = dates.value.map((e) {
      return e.toggleSelection(false);
    }).toList();

    categories.value = categories.value.map((e) {
      return e.toggleSelection(false);
    }).toList();

    onUpdateCounter();
  }

  List<String> getBudgetIds() {
    if (tab.value == BudgetTabs.status) {
      return status.value.expand((e) => e.getSelectedIds()).toList();
    } else if (tab.value == BudgetTabs.date) {
      return dates.value.expand((e) => e.getSelectedPaymentIds()).toList();
    } else if (tab.value == BudgetTabs.category) {
      return categories.value.expand((e) => e.getSelectedIds()).toList();
    }
    return [];
  }

  Future<void> openSortFilterDialog(BuildContext context) async {
    final result = await showFixedHeightBottomSheetDialog<BudgetFilterData>(
      context,
      child: BudgetSortFilterWidget(data: filter.value),
      isDraggable: true,
      fixedHeight: MediaQuery.of(context).size.height * 0.9,
    );

    if (result != null) {
      filter.value = result;
      onRefresh();
    }
  }

  Future<void> onMoveBudgets(BuildContext context) async {
    final result = await showMoveBudgetDialog(context, tab.value);

    if (result != null) {
      LoadingDialog(context).show();

      final params = MoveDeleteParams(
        budgets: getBudgetIds(),
        field: tab.value.toJson(),
        value: result,
      );

      (await _moveBudgetsUC(params)).fold(
        (error) {
          error.message.showSnackBar();
          LoadingDialog(context).hide();
        },
        (response) {
          LoadingDialog(context).hide();
          MoveDeleteAlertManager.instance.close();
          onClearSelection();
          onRefresh();
        },
      );
    }
  }

  Future<void> onDeleteBudgets(BuildContext context) async {
    final result = await showDeleteConfirmationDialog(
      context,
      message: context.strings.deleteBudgetMessage,
    );

    if (result == true) {
      LoadingDialog(context).show();

      final params = MoveDeleteParams(budgets: getBudgetIds());

      (await _deleteBudgetsUC(params)).fold(
        (error) {
          error.message.showSnackBar();
          LoadingDialog(context).hide();
        },
        (response) {
          LoadingDialog(context).hide();
          MoveDeleteAlertManager.instance.close();
          onClearSelection();
          onRefresh();
        },
      );
    }
  }

  Future<void> onExportBudgets(BuildContext context, FileType fileType) async {
    LoadingDialog(context).show();

    final params = ExportParams(exportType: SegmentType.budget, type: fileType);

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
          fileName: response.getFileName(SegmentType.budget.name),
        );

        if (result?.isNotEmpty ?? false) {
          ShareHelper.instance.shareFile(
            context.strings.budgetsExported,
            result ?? '',
          );
        }
      },
    );
  }
}

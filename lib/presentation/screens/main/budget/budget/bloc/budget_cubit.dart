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
  final GetBudgetsUC _getBudgetsUC;
  final MoveBudgetsUC _moveBudgetsUC;
  final DeleteBudgetsUC _deleteBudgetsUC;
  final GetCountsUC _getCountsUC;
  final ExportUC _exportUC;

  final filter = ValueNotifier(BudgetFilterData());
  final selection = ValueNotifier(false);
  final currentPage = ValueNotifier(0);
  final count = ValueNotifier(0);

  final statusRefreshKey = GlobalKey<RefreshIndicatorState>();
  final dateRefreshKey = GlobalKey<RefreshIndicatorState>();
  final categoryRefreshKey = GlobalKey<RefreshIndicatorState>();

  final counts = ValueNotifier(CountsData());
  final status = ValueNotifier<List<BudgetGroup>>([]);
  final dates = ValueNotifier<List<BudgetGroup>>([]);
  final categories = ValueNotifier<List<BudgetGroup>>([]);

  void onUpdateCounter() => count.value = getBudgetIds().length;

  Future<void> onCreateExpenseRouteTap(BuildContext context, {String? id, String? title}) async {
    final result = await CreateExpenseRoute(id: id, title: title).push<Budget>(context);
    if (result != null) {
      onRefresh();
    }
  }

  void onRefresh() {
    status.value = [];
    dates.value = [];
    categories.value = [];
    counts.value = CountsData();

    statusRefreshKey.currentState?.show();
    dateRefreshKey.currentState?.show();
    categoryRefreshKey.currentState?.show();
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

  Future<void> onUpdateBudget(BuildContext context, int? budget) async {
    //final budget = items.fold(0, (p, c) => p + c.totalAllocated);

    final result = await showCreateBudgetAlert(context, budget: budget.toString());

    if (result != null) {
      LoadingDialog(context).show();
      (await _updateWeddingUC(WeddingParams(budget: result))).fold(
        (error) => LoadingDialog(context).hide(),
        (response) {
          LoadingDialog(context).hide();
          counts.value = counts.value.copyWith(budget: result);
          context.read<ProfileCubit>().initProfile();
        },
      );
    }
  }

  String getGroupName(int index) {
    const items = ['status', 'date', 'category'];
    return (index >= 0 && index < items.length) ? items[index] : '';
  }

  Future<void> getBudgets({bool refresh = false}) async {
    final filters = [status.value, dates.value, categories.value];

    if (filters[currentPage.value].isNotEmpty && !refresh) return;

    if (refresh) {
      emit(const BudgetState.refresh());
    } else {
      emit(const BudgetState.loading());
    }

    final params = PaginationParams(
      groupBy: getGroupName(currentPage.value),
      sortBy: filter.value.getSortBy(),
      sort: filter.value.getSort(),
      category: filter.value.category?.id,
      priceRange: Range(min: filter.value.minPrice, max: filter.value.maxPrice),
      startDate: filter.value.startDate?.toIso8601String(),
      endDate: filter.value.endDate?.toIso8601String(),
      dueDate: filter.value.dueDate?.name,
    );

    counts.value = await _getCountsUC.getBudgetCounts();

    (await _getBudgetsUC(params)).fold(
      (error) {
        emit(BudgetState.failed(error.message));
      },
      (response) {
        if (currentPage.value == 0) {
          _onUpdateStatus(response);
        } else if (currentPage.value == 1) {
          dates.value = response;
        } else if (currentPage.value == 2) {
          categories.value = response;
        }

        emit(BudgetState.success());
      },
    );
  }

  void _onUpdateStatus(List<BudgetGroup> items) {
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
  }

  List<String> getBudgetIds() {
    if (currentPage.value == 0) {
      return status.value
          .expand((e) => e.budgets)
          .where((e) => e.selected)
          .map((e) => e.id)
          .toList();
    } else if (currentPage.value == 1) {
      return dates.value
          .expand((e) => e.budgets)
          .where((e) => e.selected)
          .map((e) => e.id)
          .toList();
    } else if (currentPage.value == 2) {
      return categories.value
          .expand((e) => e.budgets)
          .where((e) => e.selected)
          .map((e) => e.id)
          .toList();
    }
    return [];
  }

  Future<void> onMoveBudgets(BuildContext context) async {
    final result = await showMoveBudgetDialog(context, currentPage.value);

    if (result != null) {
      LoadingDialog(context).show();

      final params = MoveDeleteParams(
        budgets: getBudgetIds(),
        field: getGroupName(currentPage.value),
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
        final fileName = response.getFileName(SegmentType.budget.name);
        final result = await showDownloadAlert(
          context,
          filePath: response.filePath,
          fileName: fileName,
        );
        if (result?.isNotEmpty ?? false) {
          showInformationDialog(
            context,
            title: context.strings.exportTitle,
            message: context.strings.exportMessage.format([fileName]),
          );
        }
      },
    );
  }
}

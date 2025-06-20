import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'checklist_cubit.freezed.dart';
part 'checklist_state.dart';

class ChecklistCubit extends Cubit<ChecklistState> {
  ChecklistCubit(
    this._getChecklistsUC,
    this._moveChecklistsUC,
    this._deleteChecklistsUC,
    this._getCountsUC,
    this._exportUC,
  ) : super(const ChecklistState.initial());

  final GetChecklistsUC _getChecklistsUC;
  final MoveChecklistsUC _moveChecklistsUC;
  final DeleteChecklistsUC _deleteChecklistsUC;
  final GetCountsUC _getCountsUC;
  final ExportUC _exportUC;

  final filter = ValueNotifier(ChecklistFilterData());
  final selection = ValueNotifier(false);
  final currentPage = ValueNotifier(0);
  final count = ValueNotifier(0);

  final statusRefreshKey = GlobalKey<RefreshIndicatorState>();
  final dateRefreshKey = GlobalKey<RefreshIndicatorState>();
  final categoryRefreshKey = GlobalKey<RefreshIndicatorState>();
  final priorityRefreshKey = GlobalKey<RefreshIndicatorState>();

  final counts = ValueNotifier(CountsData());
  final status = ValueNotifier<List<ChecklistGroup>>([]);
  final dates = ValueNotifier<List<ChecklistGroup>>([]);
  final categories = ValueNotifier<List<ChecklistGroup>>([]);
  final priorities = ValueNotifier<List<ChecklistGroup>>([]);

  void onUpdateCounter() => count.value = getTaskIds().length;

  void onRefresh() {
    status.value = [];
    dates.value = [];
    categories.value = [];
    priorities.value = [];
    counts.value = CountsData();

    statusRefreshKey.currentState?.show();
    dateRefreshKey.currentState?.show();
    categoryRefreshKey.currentState?.show();
    priorityRefreshKey.currentState?.show();
  }

  Future<void> onCreateChecklistTap(BuildContext context, {String? id}) async {
    final result = await CreateChecklistRoute(id: id).push<Checklist>(context);
    if (result != null) {
      onRefresh();
    }
  }

  String getGroupName(int index) {
    const items = ['status', 'date', 'category', 'priority'];
    return (index >= 0 && index < items.length) ? items[index] : '';
  }

  Future<void> getChecklists({bool refresh = false}) async {
    final filters = [
      status.value,
      dates.value,
      categories.value,
      priorities.value,
    ];

    if (filters[currentPage.value].isNotEmpty && !refresh) return;

    if (refresh) {
      emit(const ChecklistState.refresh());
    } else {
      emit(const ChecklistState.loading());
    }

    final params = PaginationParams(
      groupBy: getGroupName(currentPage.value),
      sortBy: filter.value.getSortBy(),
      sort: filter.value.getSort(),
      status: filter.value.status?.toJson(),
      priority: filter.value.priority?.toJson(),
      startDate: filter.value.startDate?.toIso8601String(),
      endDate: filter.value.endDate?.toIso8601String(),
      dueDate: filter.value.dueDate?.name,
      category: filter.value.category?.id,
      assign: filter.value.owner?.id,
      tag: filter.value.getTags(),
    );

    counts.value = await _getCountsUC.getChecklistCounts();

    (await _getChecklistsUC(params)).fold(
      (error) {
        emit(ChecklistState.failed(error.message));
      },
      (response) {
        if (currentPage.value == 0) {
          _onUpdateStatus(response);
        } else if (currentPage.value == 1) {
          dates.value = response;
        } else if (currentPage.value == 2) {
          categories.value = response;
        } else if (currentPage.value == 3) {
          _onUpdatePriorities(response);
        }

        emit(ChecklistState.success());
      },
    );
  }

  void _onUpdateStatus(List<ChecklistGroup> items) {
    final checklists = TaskStatus.values.map((e) {
      return ChecklistGroup(groupName: e.toJson());
    }).toList();

    status.value = checklists.map((defaultItem) {
      final item = items.firstWhere(
        (e) => e.groupName == defaultItem.groupName,
        orElse: () => defaultItem,
      );

      return item.groupName == defaultItem.groupName ? item : defaultItem;
    }).toList();
  }

  void _onUpdatePriorities(List<ChecklistGroup> items) {
    final checklists = TaskPriority.values.map((e) {
      return ChecklistGroup(groupName: e.toJson());
    }).toList();

    if (items.any((e) => e.groupName.isEmpty)) {
      checklists.add(ChecklistGroup());
    }

    priorities.value = checklists.map((defaultItem) {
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

    priorities.value = priorities.value.map((e) {
      return e.toggleSelection(false);
    }).toList();
  }

  List<String> getTaskIds() {
    if (currentPage.value == 0) {
      return status.value
          .expand((e) => e.checklists)
          .where((e) => e.selected)
          .map((e) => e.id)
          .toList();
    } else if (currentPage.value == 1) {
      return dates.value
          .expand((e) => e.checklists)
          .where((e) => e.selected)
          .map((e) => e.id)
          .toList();
    } else if (currentPage.value == 2) {
      return categories.value
          .expand((e) => e.checklists)
          .where((e) => e.selected)
          .map((e) => e.id)
          .toList();
    } else if (currentPage.value == 3) {
      return priorities.value
          .expand((e) => e.checklists)
          .where((e) => e.selected)
          .map((e) => e.id)
          .toList();
    }
    return [];
  }

  Future<void> openSortFilterDialog(BuildContext context) async {
    final result = await showFixedHeightBottomSheetDialog<ChecklistFilterData>(
      context,
      child: ChecklistSortFilterWidget(data: filter.value),
      isDraggable: true,
      fixedHeight: MediaQuery.of(context).size.height * 0.9,
    );

    if (result != null) {
      filter.value = result;
      onRefresh();
    }
  }

  Future<void> onMoveTasks(BuildContext context) async {
    final result = await showMoveTaskDialog(context, currentPage.value);

    if (result != null) {
      LoadingDialog(context).show();

      final params = MoveDeleteParams(
        checklist: getTaskIds(),
        field: getGroupName(currentPage.value),
        value: result,
      );

      (await _moveChecklistsUC(params)).fold(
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

  Future<void> onDeleteTasks(BuildContext context) async {
    final ids = getTaskIds();

    final result = await showDeleteConfirmationDialog(
      context,
      message: context.strings.deleteTaskMessage,
    );

    if (result == true) {
      LoadingDialog(context).show();

      final params = MoveDeleteParams(checklist: ids);

      (await _deleteChecklistsUC(params)).fold(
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

  Future<void> onExportTasks(BuildContext context, FileType fileType) async {
    LoadingDialog(context).show();

    final params = ExportParams(exportType: SegmentType.guest, type: fileType);

    (await _exportUC(params)).fold(
      (error) {
        error.message.showSnackBar();
        LoadingDialog(context).hide();
      },
      (response) async {
        LoadingDialog(context).hide();
        final fileName = response.getFileName(SegmentType.checklist.name);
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

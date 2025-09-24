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

  final tab = ValueNotifier(CheckListTabs.status);
  final filter = ValueNotifier(ChecklistFilterData());
  final selection = ValueNotifier(false);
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

  void init() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final checks = {
        CheckListTabs.status: status.value,
        CheckListTabs.date: dates.value,
        CheckListTabs.category: categories.value,
        CheckListTabs.priority: priorities.value,
      };

      for (final entry in checks.entries.where((e) => e.value.isEmpty)) {
        getChecklists(tab: entry.key);
      }
    });
  }

  void onRefresh() {
    statusRefreshKey.currentState?.show();
    dateRefreshKey.currentState?.show();
    categoryRefreshKey.currentState?.show();
    priorityRefreshKey.currentState?.show();
  }

  Future<void> onCreateCheckList(BuildContext context, {String? id}) async {
    final result = await CreateChecklistRoute(id: id).push<Checklist>(context);
    if (result != null) {
      onRefresh();
    }
  }

  Future<void> getChecklists({CheckListTabs? tab, bool refresh = false}) async {
    if (refresh) {
      emit(const ChecklistState.refresh());
    } else {
      emit(const ChecklistState.loading());
    }

    final params = PaginationParams(
      groupBy: (tab ?? this.tab.value).toJson(),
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
      (error) => emit(ChecklistState.failed(error.message)),
      (response) {
        if (tab == CheckListTabs.status) {
          _onUpdateStatus(response);
        } else if (tab == CheckListTabs.date) {
          dates.value = response;
        } else if (tab == CheckListTabs.category) {
          categories.value = response;
        } else if (tab == CheckListTabs.priority) {
          _onUpdatePriorities(response);
        }

        emit(ChecklistState.success());
      },
    );
  }

  void _onUpdateStatus(List<ChecklistGroup> items) {
    if (filter.value.status == null) {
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
    } else {
      status.value = items;
    }
  }

  void _onUpdatePriorities(List<ChecklistGroup> items) {
    if (filter.value.priority == null) {
      final checklists = TaskPriority.values.reversed.map((e) {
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
    } else {
      priorities.value = items;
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

    priorities.value = priorities.value.map((e) {
      return e.toggleSelection(false);
    }).toList();

    onUpdateCounter();
  }

  List<String> getTaskIds() {
    if (tab.value == CheckListTabs.status) {
      return status.value.expand((e) => e.getSelectedIds()).toList();
    } else if (tab.value == CheckListTabs.date) {
      return dates.value.expand((e) => e.getSelectedIds()).toList();
    } else if (tab.value == CheckListTabs.category) {
      return categories.value.expand((e) => e.getSelectedIds()).toList();
    } else if (tab.value == CheckListTabs.priority) {
      return priorities.value.expand((e) => e.getSelectedIds()).toList();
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
    final result = await showMoveTaskDialog(context, tab.value);

    if (result != null) {
      LoadingDialog(context).show();

      final params = MoveDeleteParams(
        checklist: getTaskIds(),
        field: tab.value.toJson(),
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

        final result = await showDownloadAlert(
          context,
          filePath: response.filePath,
          fileName: response.getFileName(SegmentType.checklist.name),
        );

        if (result?.isNotEmpty ?? false) {
          ShareHelper.instance.shareFile(
            context.strings.checkListExported,
            result ?? '',
          );
        }
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'checklist_cubit.freezed.dart';

part 'checklist_state.dart';

class ChecklistCubit extends Cubit<ChecklistState> {
  ChecklistCubit(this._getChecklistsUC) : super(const ChecklistState.initial());

  final GetChecklistsUC _getChecklistsUC;

  final selection = ValueNotifier(false);
  final currentPage = ValueNotifier(0);
  final count = ValueNotifier(0);

  final statusRefreshKey = GlobalKey<RefreshIndicatorState>();
  final dateRefreshKey = GlobalKey<RefreshIndicatorState>();
  final categoryRefreshKey = GlobalKey<RefreshIndicatorState>();

  final status = ValueNotifier<List<ChecklistGroup>>([]);
  final dates = ValueNotifier<List<ChecklistGroup>>([]);
  final categories = ValueNotifier<List<ChecklistGroup>>([]);

  void onUpdateCounter() {
    //count.value = getGuestIds().length;
  }

  void onRefresh() {
    statusRefreshKey.currentState?.show();
    dateRefreshKey.currentState?.show();
    categoryRefreshKey.currentState?.show();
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
    final filters = [status.value, dates.value, categories.value];

    if (filters[currentPage.value].isNotEmpty && !refresh) return;

    if (refresh) {
      emit(const ChecklistState.refresh());
    } else {
      emit(const ChecklistState.loading());
    }

    final params = PaginationParams(
      groupBy: getGroupName(currentPage.value),
      sortBy: 'groupName',
    );

    (await _getChecklistsUC(params)).fold(
      (error) => emit(ChecklistState.failed(error.message)),
      (response) {
        if (currentPage.value == 0) {
          _onUpdateStatus(response);
        } else if (currentPage.value == 1) {
          dates.value = response;
        } else if (currentPage.value == 2) {
          categories.value = response;
        }

        emit(ChecklistState.success());
      },
    );
  }

  void _onUpdateStatus(List<ChecklistGroup> items) {
    final checklists = TaskStatus.values.map((status) {
      return ChecklistGroup(groupName: status.toJson());
    }).toList();

    status.value = checklists.map((defaultItem) {
      final item = items.firstWhere(
        (e) => e.groupName == defaultItem.groupName,
        orElse: () => defaultItem,
      );

      return item.groupName == defaultItem.groupName ? item : defaultItem;
    }).toList();
  }

  void onClearSelection() {
    selection.value = false;
  }
}

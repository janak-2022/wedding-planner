import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'analytics_cubit.freezed.dart';

part 'analytics_state.dart';

class AnalyticsCubit extends Cubit<AnalyticsState> {
  AnalyticsCubit(
    this._getGuestAnalyticsUC,
    this._getChecklistAnalyticsUC,
    this._getBudgetAnalyticsUC,
    this._getSupplierAnalyticsUC,
  ) : super(const AnalyticsState.initial());

  final GetGuestAnalyticsUC _getGuestAnalyticsUC;
  final GetChecklistAnalyticsUC _getChecklistAnalyticsUC;
  final GetBudgetAnalyticsUC _getBudgetAnalyticsUC;
  final GetSupplierAnalyticsUC _getSupplierAnalyticsUC;

  final refreshKey = GlobalKey<RefreshIndicatorState>();

  final guestData = ValueNotifier<GuestAnalytics?>(null);
  final checklistData = ValueNotifier<ChecklistAnalytics?>(null);
  final budgetData = ValueNotifier<BudgetAnalytics?>(null);
  final supplierData = ValueNotifier<SupplierAnalytics?>(null);

  final date = ValueNotifier<DateTime>(DateTime.now());

  final epOverdue = ValueNotifier(false);
  final epCategory = ValueNotifier(false);
  final epAssignee = ValueNotifier(false);

  Future<void> getGuestAnalytics({bool refresh = false}) async {
    if (refresh) {
      emit(AnalyticsState.refresh());
    } else {
      emit(AnalyticsState.loading());
    }
    (await _getGuestAnalyticsUC()).fold(
      (error) => emit(AnalyticsState.failed()),
      (response) {
        guestData.value = response;
        emit(AnalyticsState.success());
      },
    );
  }

  Future<void> getChecklistAnalytics({
    bool refresh = false,
    String? year,
  }) async {
    if (refresh) {
      emit(AnalyticsState.refresh());
    } else {
      emit(AnalyticsState.loading());
    }

    final params = AnalyticsParams(
      month: date.value.month.toString(),
      year: date.value.year.toString(),
    );

    (await _getChecklistAnalyticsUC(params)).fold(
      (error) => emit(AnalyticsState.failed()),
      (response) {
        checklistData.value = response;
        emit(AnalyticsState.success());
      },
    );
  }

  Future<void> getBudgetAnalytics({bool refresh = false, String? year}) async {
    if (refresh) {
      emit(AnalyticsState.refresh());
    } else {
      emit(AnalyticsState.loading());
    }

    final params = AnalyticsParams(
      month: date.value.month.toString(),
      year: date.value.year.toString(),
    );

    (await _getBudgetAnalyticsUC(params)).fold(
      (error) => emit(AnalyticsState.failed()),
      (response) {
        budgetData.value = response;
        emit(AnalyticsState.success());
      },
    );
  }

  Future<void> getSupplierAnalytics({
    bool refresh = false,
    String? year,
  }) async {
    if (refresh) {
      emit(AnalyticsState.refresh());
    } else {
      emit(AnalyticsState.loading());
    }

    (await _getSupplierAnalyticsUC()).fold(
      (error) => emit(AnalyticsState.failed()),
      (response) {
        supplierData.value = response;
        emit(AnalyticsState.success());
      },
    );
  }
}

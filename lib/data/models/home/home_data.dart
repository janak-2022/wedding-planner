import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'home_data.freezed.dart';
part 'home_data.g.dart';

@freezed
abstract class HomeData with _$HomeData {
  const HomeData._();

  const factory HomeData({
    @Default(BudgetCount()) BudgetCount budgetCount,
    @Default(ChecklistCount()) ChecklistCount checklistCount,
    @Default(GuestCount()) GuestCount guestCount,
    @Default(SupplierCount()) SupplierCount supplierCount,
    @Default(Countdown()) Countdown countdown,
    @Default([]) List<Checklist> checklists,
    @Default([]) List<Timetable> timeTable,
    @Default([]) List<Blog> blogs,
  }) = _HomeData;

  factory HomeData.fromJson(Map<String, dynamic> json) =>
      _$HomeDataFromJson(json);
}

@freezed
abstract class BudgetCount with _$BudgetCount {
  const BudgetCount._();

  const factory BudgetCount({
    @Default(0) int total,
    @Default([]) List<BudgetGroup> status,
  }) = _BudgetCount;

  factory BudgetCount.fromJson(Map<String, dynamic> json) =>
      _$BudgetCountFromJson(json);
}

@freezed
abstract class ChecklistCount with _$ChecklistCount {
  const ChecklistCount._();

  const factory ChecklistCount({
    @Default(0) int total,
    @Default([]) List<ChecklistGroup> status,
  }) = _ChecklistCount;

  factory ChecklistCount.fromJson(Map<String, dynamic> json) =>
      _$ChecklistCountFromJson(json);
}

@freezed
abstract class GuestCount with _$GuestCount {
  const GuestCount._();

  const factory GuestCount({
    @Default(0) int total,
    @Default([]) List<GuestGroup> status,
  }) = _GuestCount;

  factory GuestCount.fromJson(Map<String, dynamic> json) =>
      _$GuestCountFromJson(json);
}

@freezed
abstract class SupplierCount with _$SupplierCount {
  const SupplierCount._();

  const factory SupplierCount({
    @Default(0) int total,
    @Default([]) List<SupplierGroup> status,
  }) = _SupplierCount;

  factory SupplierCount.fromJson(Map<String, dynamic> json) =>
      _$SupplierCountFromJson(json);
}


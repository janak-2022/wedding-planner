import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'counts.freezed.dart';
part 'counts.g.dart';

@freezed
abstract class CountsData with _$CountsData {
  const CountsData._();

  const factory CountsData({
    @Default(0) int total,
    @Default([]) List<Counts> status,
    @Default([]) List<Counts> table,
    @Default([]) List<Counts> menu,
    @Default([]) List<Counts> relationship,
    @Default([]) List<Counts> accommodation,
    @Default([]) List<Counts> priority,
  }) = _CountsData;

  factory CountsData.fromJson(Map<String, dynamic> json) => _$CountsDataFromJson(json);

  List<Counts> getGuestStatus(BuildContext context) {
    return Status.values.reversed.map((element) {
      final item = status.firstWhereOrNull((e) => element == Status.fromString(e.groupName));
      return item?.copyWith(groupName: element.localizedValue(context)) ??
          Counts(groupName: element.localizedValue(context));
    }).toList();
  }

  List<Counts> getTables(BuildContext context) {
    return AllocationStatus.values.map((element) {
      final item = table.firstWhereOrNull(
        (e) => element == AllocationStatus.fromString(e.groupName),
      );

      if (item != null) {
        return item.copyWith(groupName: element.localizedValue(context));
      }
      return Counts(groupName: element.localizedValue(context));
    }).toList();
  }

  List<Counts> getMenus(BuildContext context) {
    if (menu.length <= 3) return List.of(menu);

    final sorted = List<Counts>.from(menu)/*..sort((a, b) => b.count.compareTo(a.count))*/;

    final items = sorted.take(2).toList();
    final otherCount = sorted.skip(2).fold(0, (sum, item) => sum + item.count);

    if(otherCount > 0) {
      items.add(Counts(groupName: context.strings.others, count: otherCount));
    }

    return items;
  }

  List<Counts> getRelationship(BuildContext context) {
    if (relationship.length <= 3) return List.of(relationship);

    final sorted = List<Counts>.from(relationship)/*..sort((a, b) => b.count.compareTo(a.count))*/;

    final items = sorted.take(2).toList();
    final otherCount = sorted.skip(2).fold(0, (sum, item) => sum + item.count);

    if(otherCount > 0) {
      items.add(Counts(groupName: context.strings.others, count: otherCount));
    }

    return items;
  }

  List<Counts> getAccommodation(BuildContext context) {
    return AllocationStatus.values.map((element) {
      final item = accommodation.firstWhereOrNull(
        (e) => element == AllocationStatus.fromString(e.groupName),
      );

      if (item != null) {
        return item.copyWith(groupName: element.localizedValue(context));
      }
      return Counts(groupName: element.localizedValue(context));
    }).toList();
  }

  List<Counts> getChecklistStatus(BuildContext context) {
    return TaskStatus.values.reversed.map((element) {
      final item = status.firstWhereOrNull((e) => element == TaskStatus.fromString(e.groupName));
      return item?.copyWith(groupName: element.localizedValue(context)) ??
          Counts(groupName: element.localizedValue(context));
    }).toList();
  }

  List<Counts> getPriority(BuildContext context) {
    return TaskPriority.values.reversed.map((element) {
      final item = priority.firstWhereOrNull(
        (e) => element == TaskPriority.fromString(e.groupName),
      );
      return item?.copyWith(groupName: element.localizedValue(context)) ??
          Counts(groupName: element.localizedValue(context));
    }).toList();
  }

  List<Counts> getBudgetStatus(BuildContext context) {
    return BudgetStatus.values.reversed.map((element) {
      final item = status.firstWhereOrNull((e) => element == BudgetStatus.fromString(e.groupName));
      return item?.copyWith(groupName: element.localizedValue(context)) ??
          Counts(groupName: element.localizedValue(context));
    }).toList();
  }

  List<Counts> getSupplierStatus(BuildContext context) {
    return SupplierStatus.values.reversed.map((element) {
      final item = status.firstWhereOrNull((e) => element == SupplierStatus.fromString(e.groupName));
      return item?.copyWith(groupName: element.localizedValue(context)) ??
          Counts(groupName: element.localizedValue(context));
    }).toList();
  }
}

@freezed
abstract class Counts with _$Counts {
  const Counts._();

  const factory Counts({@Default(0) int count, @Default('') String groupName}) = _Counts;

  factory Counts.fromJson(Map<String, dynamic> json) => _$CountsFromJson(json);
}

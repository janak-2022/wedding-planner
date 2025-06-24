import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'tabs.g.dart';

@JsonEnum(alwaysCreate: true)
enum GuestTabs {
  @JsonValue('status')
  status,
  @JsonValue('table')
  table,
  @JsonValue('menu')
  menu,
  @JsonValue('relationship')
  relationship,
  @JsonValue('accommodation')
  accommodation;

  static GuestTabs? fromString(String value) {
    return GuestTabs.values.firstWhere((e) {
      return _$GuestTabsEnumMap[e] == value;
    });
  }

  String toJson() => _$GuestTabsEnumMap[this]!;

  String localizedValue(BuildContext context) {
    switch (this) {
      case GuestTabs.status:
        return context.strings.status;
      case GuestTabs.table:
        return context.strings.table;
      case GuestTabs.menu:
        return context.strings.menu;
      case GuestTabs.relationship:
        return context.strings.relationship;
      case GuestTabs.accommodation:
        return context.strings.accommodation;
    }
  }
}

@JsonEnum(alwaysCreate: true)
enum CheckListTabs {
  @JsonValue('status')
  status,
  @JsonValue('date')
  date,
  @JsonValue('category')
  category,
  @JsonValue('priority')
  priority;

  static CheckListTabs? fromString(String value) {
    return CheckListTabs.values.firstWhere((e) {
      return _$CheckListTabsEnumMap[e] == value;
    });
  }

  String toJson() => _$CheckListTabsEnumMap[this]!;

  String localizedValue(BuildContext context) {
    switch (this) {
      case CheckListTabs.status:
        return context.strings.status;
      case CheckListTabs.date:
        return context.strings.date;
      case CheckListTabs.category:
        return context.strings.category;
      case CheckListTabs.priority:
        return context.strings.priority;
    }
  }
}

@JsonEnum(alwaysCreate: true)
enum BudgetTabs {
  @JsonValue('status')
  status,
  @JsonValue('date')
  date,
  @JsonValue('category')
  category;

  static BudgetTabs? fromString(String value) {
    return BudgetTabs.values.firstWhere((e) {
      return _$BudgetTabsEnumMap[e] == value;
    });
  }

  String toJson() => _$BudgetTabsEnumMap[this]!;

  String localizedValue(BuildContext context) {
    switch (this) {
      case BudgetTabs.status:
        return context.strings.status;
      case BudgetTabs.date:
        return context.strings.date;
      case BudgetTabs.category:
        return context.strings.category;
    }
  }
}

@JsonEnum(alwaysCreate: true)
enum SupplierTabs {
  @JsonValue('status')
  status,
  @JsonValue('category')
  category,
  @JsonValue('favorites')
  favorites;

  static SupplierTabs? fromString(String value) {
    return SupplierTabs.values.firstWhere((e) {
      return _$SupplierTabsEnumMap[e] == value;
    });
  }

  String toJson() => _$SupplierTabsEnumMap[this]!;

  String localizedValue(BuildContext context) {
    switch (this) {
      case SupplierTabs.status:
        return context.strings.status;
      case SupplierTabs.category:
        return context.strings.category;
      case SupplierTabs.favorites:
        return context.strings.favourite;
    }
  }
}

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'supplier_group.freezed.dart';
part 'supplier_group.g.dart';

@freezed
abstract class SupplierGroup with _$SupplierGroup {
  const SupplierGroup._();

  const factory SupplierGroup({
    @Default(0) int count,
    @Default('') String groupName,
    @Default('') String groupIcon,
    @Default([]) List<Supplier> suppliers,
  }) = _SupplierGroup;

  factory SupplierGroup.fromJson(Map<String, dynamic> json) =>
      _$SupplierGroupFromJson(json);

  bool get selected {
    if (suppliers.isEmpty) return false;
    return suppliers.every((e) => e.selected);
  }

  SupplierGroup toggleSelection(bool selected) {
    final items = suppliers.map((budget) {
      return budget.copyWith(selected: selected);
    }).toList();

    return copyWith(suppliers: items);
  }
}

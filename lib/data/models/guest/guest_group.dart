import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'guest_group.freezed.dart';

part 'guest_group.g.dart';

@freezed
abstract class GuestGroup with _$GuestGroup {
  const GuestGroup._();

  const factory GuestGroup({
    @Default(0) int count,
    @Default('') String groupName,
    @Default('') String groupValue,
    @Default([]) List<Guest> guests,
    @Default([]) List<GuestTable> tables,
  }) = _GuestGroup;

  factory GuestGroup.fromJson(Map<String, dynamic> json) =>
      _$GuestGroupFromJson(json);
}

@freezed
abstract class GuestTable with _$GuestTable {
  const GuestTable._();

  const factory GuestTable({
    @Default('') String tableId,
    @Default('') String tableName,
    @Default(0) int count,
    @Default([]) List<Guest> guests,
    @Default(0) int tableAllocated,
    @Default(0) int tableCapacity,
  }) = _GuestTable;

  factory GuestTable.fromJson(Map<String, dynamic> json) =>
      _$GuestTableFromJson(json);
}

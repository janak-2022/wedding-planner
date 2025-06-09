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
    @JsonKey(fromJson: _fromJson) @Default('') String groupValue,
    @Default([]) List<Guest> guests,
    @Default([]) List<GuestTable> tables,
    @Default([]) List<GuestAccommodation> accommodations,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(false)
    bool selected,
  }) = _GuestGroup;

  factory GuestGroup.fromJson(Map<String, dynamic> json) =>
      _$GuestGroupFromJson(json);
}

String _fromJson(dynamic value) {
  if (value is Map<String, dynamic>) {
    return value['name'] as String;
  }
  return (value as String?) ?? '';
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

@freezed
abstract class GuestAccommodation with _$GuestAccommodation {
  const GuestAccommodation._();

  const factory GuestAccommodation({
    @Default('') String accommodationId,
    @Default('') String accommodationName,
    @Default(0) int count,
    @Default([]) List<Guest> guests,
    @Default(0) int accommodationAllocated,
    @Default(0) int accommodationCapacity,
  }) = _GuestAccommodation;

  factory GuestAccommodation.fromJson(Map<String, dynamic> json) =>
      _$GuestAccommodationFromJson(json);
}

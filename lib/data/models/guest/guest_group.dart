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
  }) = _GuestGroup;

  factory GuestGroup.fromJson(Map<String, dynamic> json) =>
      _$GuestGroupFromJson(json);

  bool get isGuestSelected {
    if (guests.isEmpty) {
      return false;
    }

    return guests.every((e) {
      return e.selected &&
          e.companions.every((companion) => companion.selected);
    });
  }

  bool get isTableSelected {
    if (tables.isEmpty) {
      return false;
    }

    return tables.every((e) {
      return e.selected && e.guests.every((guest) => guest.selected);
    });
  }

  bool get isAccommodationSelected {
    if (accommodations.isEmpty) {
      return false;
    }

    return accommodations.every((e) {
      return e.selected && e.guests.every((guest) => guest.selected);
    });
  }

  GuestGroup toggleGuestSelection(bool selected) {
    final updatedGuests = guests.map((guest) {
      return guest.toggleSelection(selected);
    }).toList();

    return copyWith(guests: updatedGuests);
  }

  GuestGroup toggleTableSelection(bool selected) {
    final updateTables = tables.map((table) {
      return table.toggleSelection(selected);
    }).toList();

    return copyWith(tables: updateTables);
  }

  GuestGroup toggleAccommodationSelection(bool selected) {
    final updateAccommodation = accommodations.map((accommodation) {
      return accommodation.toggleSelection(selected);
    }).toList();

    return copyWith(accommodations: updateAccommodation);
  }

  List<String> getGuestSelectedIds() {
    final guestIds = guests.where((g) => g.selected).map((g) => g.id);
    final companionIds = guests
        .expand((g) => g.companions)
        .where((c) => c.selected)
        .map((c) => c.id);
    return [...guestIds, ...companionIds].toList();
  }

  List<String> getTableGuestIds() {
    return tables
        .where((table) => table.selected)
        .expand((table) => table.guests)
        .where((guest) => guest.selected)
        .map((guest) => guest.id)
        .toList();
  }

  List<String> getAccommodationGuestIds() {
    return accommodations
        .where((accommodation) => accommodation.selected)
        .expand((accommodation) => accommodation.guests)
        .where((guest) => guest.selected)
        .map((guest) => guest.id)
        .toList();
  }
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
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(false)
    bool selected,
  }) = _GuestTable;

  factory GuestTable.fromJson(Map<String, dynamic> json) =>
      _$GuestTableFromJson(json);

  bool get isGuestSelected {
    if (guests.isEmpty) {
      return false;
    }

    return guests.every((e) {
      return e.selected &&
          e.companions.every((companion) => companion.selected);
    });
  }

  GuestTable toggleSelection(bool selected) {
    return copyWith(
      selected: selected,
      guests: guests.map((e) => e.copyWith(selected: selected)).toList(),
    );
  }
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
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(false)
    bool selected,
  }) = _GuestAccommodation;

  factory GuestAccommodation.fromJson(Map<String, dynamic> json) =>
      _$GuestAccommodationFromJson(json);

  bool get isGuestSelected {
    if (guests.isEmpty) {
      return false;
    }

    return guests.every((e) {
      return e.selected &&
          e.companions.every((companion) => companion.selected);
    });
  }

  GuestAccommodation toggleSelection(bool selected) {
    return copyWith(
      selected: selected,
      guests: guests.map((e) => e.copyWith(selected: selected)).toList(),
    );
  }
}

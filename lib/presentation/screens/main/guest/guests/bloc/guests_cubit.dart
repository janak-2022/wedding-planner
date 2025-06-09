import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_contact_picker/flutter_native_contact_picker.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'guests_cubit.freezed.dart';

part 'guests_state.dart';

class GuestsCubit extends Cubit<GuestsState> {
  GuestsCubit(this._getGuestsUC, this._moveGuestsUC)
    : super(const GuestsState.initial());

  final GetGuestsUC _getGuestsUC;
  final MoveGuestsUC _moveGuestsUC;

  final filter = ValueNotifier<GuestFilterData>(GuestFilterData());
  final selection = ValueNotifier(false);

  final status = ValueNotifier<List<GuestGroup>>([]);
  final table = ValueNotifier<List<GuestGroup>>([]);
  final menu = ValueNotifier<List<GuestGroup>>([]);
  final relationship = ValueNotifier<List<GuestGroup>>([]);
  final accommodation = ValueNotifier<List<GuestGroup>>([]);
  final currentPage = ValueNotifier(0);

  Future<void> onCreateGuestTap(BuildContext context) async {
    final result = await showContactAlert(context);
    if (result == ContactType.contact) {
      final picker = FlutterNativeContactPicker();
      final contact = await picker.selectContact();
      if (contact != null) {
        final firstName = contact.fullName.firstName;
        final lastName = contact.fullName.lastName;
        onGuestDetails(context, firstName: firstName, lastName: lastName);
      }
    } else if (result == ContactType.manually) {
      onGuestDetails(context);
    }
  }

  Future<void> onGuestDetails(
    BuildContext context, {
    String? id,
    String? firstName,
    String? lastName,
  }) async {
    final result = await CreateGuestRoutes(
      id: id,
      firstName: firstName,
      lastName: lastName,
    ).push<Guest>(context);

    if (result != null) {
      Future.microtask(() => getGuests());
    }
  }

  String getGroupName(int index) {
    const items = ['status', 'table', 'menu', 'relationship', 'accommodation'];
    return (index >= 0 && index < items.length) ? items[index] : '';
  }

  Future<void> getGuests() async {
    if (currentPage.value == 0 && status.value.isNotEmpty) {
      return;
    } else if (currentPage.value == 1 && table.value.isNotEmpty) {
      return;
    } else if (currentPage.value == 2 && menu.value.isNotEmpty) {
      return;
    } else if (currentPage.value == 3 && relationship.value.isNotEmpty) {
      return;
    } else if (currentPage.value == 4 && accommodation.value.isNotEmpty) {
      return;
    }

    emit(const GuestsState.loading());

    final params = PaginationParams(
      groupBy: getGroupName(currentPage.value),
      sortBy: filter.value.getSortBy(),
      sort: filter.value.getSort(),
      age: AgeRange(min: filter.value.minAge, max: filter.value.maxAge),
      ageGroup: filter.value.ageGroup?.toJson(),
      gender: filter.value.gender?.toJson(),
      table: filter.value.table?.id,
      menu: filter.value.menu?.id,
      relationship: filter.value.relationship?.id,
      accommodation: filter.value.accommodation?.id,
    );

    (await _getGuestsUC(params)).fold(
      (error) => emit(GuestsState.failed(error.message)),
      (response) {
        if (currentPage.value == 0) {
          _onUpdateStatus(response.data ?? []);
        } else if (currentPage.value == 1) {
          _onUpdateTable(response.data ?? []);
        } else if (currentPage.value == 2) {
          _onUpdateMenu(response.data ?? []);
        } else if (currentPage.value == 3) {
          _onUpdateRelationship(response.data ?? []);
        } else if (currentPage.value == 4) {
          _onUpdateAccommodation(response.data ?? []);
        }
        emit(GuestsState.success());
      },
    );
  }

  void _onUpdateStatus(List<GuestGroup> items) {
    final guestGroups = Status.values.map((status) {
      return GuestGroup(
        groupName: status.toJson(),
        groupValue: status.toJson(),
      );
    }).toList();

    status.value = guestGroups.map((defaultItem) {
      final item = items.firstWhere(
        (e) => e.groupName == defaultItem.groupName,
        orElse: () => defaultItem,
      );

      return item.groupName == defaultItem.groupName
          ? item.copyWith(groupValue: defaultItem.groupValue)
          : defaultItem;
    }).toList();
  }

  void _onUpdateTable(List<GuestGroup> items) {
    final guestTables = [
      GuestGroup(groupName: 'notAllocated', groupValue: 'notAllocated'),
      GuestGroup(groupName: 'partiallyFilled', groupValue: 'partiallyFilled'),
      GuestGroup(groupName: 'allocatedFully', groupValue: 'allocatedFully'),
    ];

    table.value = guestTables.map((defaultItem) {
      final item = items.firstWhere(
        (e) => e.groupName == defaultItem.groupName,
        orElse: () => defaultItem,
      );

      return item.groupName == defaultItem.groupName
          ? item.copyWith(groupValue: defaultItem.groupValue)
          : defaultItem;
    }).toList();
  }

  void _onUpdateMenu(List<GuestGroup> items) {
    final groupMenu = List<GuestGroup>.from(items, growable: true);

    groupMenu.sort((a, b) {
      final aIsEmpty = a.groupValue.isEmpty;
      final bIsEmpty = b.groupValue.isEmpty;

      if (aIsEmpty && !bIsEmpty) return 1;
      if (!aIsEmpty && bIsEmpty) return -1;

      return 0;
    });

    menu.value = groupMenu;
  }

  void _onUpdateRelationship(List<GuestGroup> items) {
    final groupRelationship = List<GuestGroup>.from(items, growable: true);

    groupRelationship.sort((a, b) {
      final aIsEmpty = a.groupValue.isEmpty;
      final bIsEmpty = b.groupValue.isEmpty;

      if (aIsEmpty && !bIsEmpty) return 1;
      if (!aIsEmpty && bIsEmpty) return -1;

      return 0;
    });

    relationship.value = groupRelationship;
  }

  void _onUpdateAccommodation(List<GuestGroup> items) {
    final groupAccommodation = [
      GuestGroup(groupName: 'notAllocated', groupValue: 'notAllocated'),
      GuestGroup(groupName: 'partiallyFilled', groupValue: 'partiallyFilled'),
      GuestGroup(groupName: 'allocatedFully', groupValue: 'allocatedFully'),
    ];

    accommodation.value = groupAccommodation.map((defaultItem) {
      final item = items.firstWhere(
        (e) => e.groupName == defaultItem.groupName,
        orElse: () => defaultItem,
      );

      return item.groupName == defaultItem.groupName
          ? item.copyWith(groupValue: defaultItem.groupValue)
          : defaultItem;
    }).toList();
  }

  Future<void> openSortFilterDialog(BuildContext context) async {
    final result = await showFixedHeightBottomSheetDialog<GuestFilterData>(
      context,
      child: GuestSortFilterWidget(data: filter.value),
      isDraggable: true,
      fixedHeight: MediaQuery.of(context).size.height * 0.9,
    );

    if (result != null) {
      filter.value = result;
      Future.microtask(() => getGuests());
    }
  }

  void onClearSelection() {
    selection.value = false;

    final status = this.status.value.map((companion) {
      return companion.toggleSelection(false);
    }).toList();

    this.status.value = [...status];
  }

  Future<void> onMoveGuests(BuildContext context) async {
    final ids = status.value.expand((e) => e.getSelectedIds()).toList();

    if (ids.isEmpty) {
      context.strings.erMoveGuestSelect.showToast();
      return;
    }

    final result = await showMoveStatusDialog(context);

    if (result != null) {
      LoadingDialog(context).show();

      final params = GuestMoveParams(
        guests: ids,
        field: getGroupName(currentPage.value),
        value: result.name,
      );

      (await _moveGuestsUC(params)).fold(
        (error) {
          LoadingDialog(context).hide();
        },
        (response) {
          LoadingDialog(context).hide();
          onClearSelection();
          getGuests();
        },
      );
    }
  }

  Future<void> onDeleteGuests(BuildContext context) async {}
}

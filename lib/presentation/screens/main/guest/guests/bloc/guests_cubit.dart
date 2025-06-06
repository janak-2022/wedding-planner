import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_contact_picker/flutter_native_contact_picker.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'guests_cubit.freezed.dart';

part 'guests_state.dart';

class GuestsCubit extends Cubit<GuestsState> {
  GuestsCubit(this._getGuestsUC) : super(const GuestsState.initial());

  final GetGuestsUC _getGuestsUC;

  final filter = ValueNotifier<GuestFilterData>(GuestFilterData());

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
      Future.microtask(() => getGuests(context));
    }
  }

  String getGroupName(int index) {
    const items = ['status', 'table', 'menu', 'relationship', 'accommodation'];
    return (index >= 0 && index < items.length) ? items[index] : '';
  }

  Future<void> getGuests(BuildContext context) async {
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
          _onUpdateStatus(context, response.data ?? []);
        } else if (currentPage.value == 1) {
          _onUpdateTable(context, response.data ?? []);
        } else if (currentPage.value == 2) {
          _onUpdateMenu(context, response.data ?? []);
        } else if (currentPage.value == 3) {
          _onUpdateRelationship(context, response.data ?? []);
        } else if (currentPage.value == 4) {
          _onUpdateAccommodation(context, response.data ?? []);
        }
        emit(GuestsState.success());
      },
    );
  }

  void _onUpdateStatus(BuildContext context, List<GuestGroup> items) {
    final guestGroups = Status.values.map((status) {
      return GuestGroup(
        groupName: status.toJson(),
        groupValue: status.localizedValue(context),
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

  void _onUpdateTable(BuildContext context, List<GuestGroup> items) {
    final guestTables = [
      GuestGroup(
        groupName: 'notAllocated',
        groupValue: context.strings.notAllocated,
      ),
      GuestGroup(
        groupName: 'partiallyFilled',
        groupValue: context.strings.partiallyFilled,
      ),
      GuestGroup(
        groupName: 'allocatedFully',
        groupValue: context.strings.allocatedFully,
      ),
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

  void _onUpdateMenu(BuildContext context, List<GuestGroup> items) {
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

  void _onUpdateRelationship(BuildContext context, List<GuestGroup> items) {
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

  void _onUpdateAccommodation(BuildContext context, List<GuestGroup> items) {
    final groupAccommodation = [
      GuestGroup(
        groupName: 'notAllocated',
        groupValue: context.strings.notAllocated,
      ),
      GuestGroup(
        groupName: 'partiallyFilled',
        groupValue: context.strings.partiallyFilled,
      ),
      GuestGroup(
        groupName: 'allocatedFully',
        groupValue: context.strings.allocatedFully,
      ),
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
      Future.microtask(() => getGuests(context));
    }
  }
}

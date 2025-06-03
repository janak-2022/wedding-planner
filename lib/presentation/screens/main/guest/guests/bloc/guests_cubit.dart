import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_contact_picker/flutter_native_contact_picker.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'guests_cubit.freezed.dart';

part 'guests_state.dart';

class GuestsCubit extends Cubit<GuestsState> {
  GuestsCubit(this._getGuestsUC) : super(const GuestsState.initial());

  final GetGuestsUC _getGuestsUC;

  final status = ValueNotifier<List<GuestGroup>>([]);
  final table = ValueNotifier<List<GuestGroup>>([]);
  final menu = ValueNotifier<List<GuestGroup>>([]);
  final relationship = ValueNotifier<List<GuestGroup>>([]);

  Future<void> pickContact(BuildContext context) async {
    final picker = FlutterNativeContactPicker();
    final contact = await picker.selectContact();
    if (contact != null) {
      final firstName = _getFirstName(contact.fullName ?? '');
      final lastName = _getLastName(contact.fullName ?? '');

      CreateGuestRoutes(
        firstName: firstName,
        lastName: lastName,
      ).push<bool>(context);
    }
  }

  String _getFirstName(String fullName) {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    return parts.isNotEmpty ? parts.first : '';
  }

  String _getLastName(String fullName) {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return parts.last;
    }
    return '';
  }

  String getGroupName(int index) {
    const groupNames = ['status', 'table', 'menu', 'relationship'];
    return (index >= 0 && index < groupNames.length) ? groupNames[index] : '';
  }

  Future<void> getGuests(BuildContext context, int index) async {
    emit(const GuestsState.loading());

    final params = PaginationParams(groupBy: getGroupName(index));

    (await _getGuestsUC(params)).fold(
      (error) {
        emit(GuestsState.failed());
      },
      (response) {
        if (index == 0) {
          _onUpdateStatusData(context, response.data ?? []);
        } else if (index == 1) {
          _onUpdateTableData(context, response.data ?? []);
        } else if (index == 2) {
          _onUpdateMenuData(context, response.data ?? []);
        } else if (index == 3) {
          _onUpdateRelationshipData(context, response.data ?? []);
        }
        emit(GuestsState.success());
      },
    );
  }

  void _onUpdateStatusData(BuildContext context, List<GuestGroup> items) {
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

  void _onUpdateTableData(BuildContext context, List<GuestGroup> items) {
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

  void _onUpdateMenuData(BuildContext context, List<GuestGroup> items) {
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

  void _onUpdateRelationshipData(BuildContext context, List<GuestGroup> items) {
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
}

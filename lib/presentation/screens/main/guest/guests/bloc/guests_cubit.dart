import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_contact_picker/flutter_native_contact_picker.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'guests_cubit.freezed.dart';

part 'guests_state.dart';

class GuestsCubit extends Cubit<GuestsState> {
  GuestsCubit(
    this._getGuestsUC,
    this._moveGuestsUC,
    this._deleteGuestsUC,
    this._getCountsUC,
    this._exportUC,
    this._resetGuestsUC,
  ) : super(const GuestsState.initial());

  final GetGuestsUC _getGuestsUC;
  final MoveGuestsUC _moveGuestsUC;
  final DeleteGuestsUC _deleteGuestsUC;
  final GetCountsUC _getCountsUC;
  final ExportUC _exportUC;
  final ResetGuestsUC _resetGuestsUC;

  final tab = ValueNotifier(GuestTabs.status);
  final filter = ValueNotifier(GuestFilterData());
  final selection = ValueNotifier(false);
  final count = ValueNotifier(0);

  final statusRefreshKey = GlobalKey<RefreshIndicatorState>();
  final tableRefreshKey = GlobalKey<RefreshIndicatorState>();
  final menuRefreshKey = GlobalKey<RefreshIndicatorState>();
  final relationRefreshKey = GlobalKey<RefreshIndicatorState>();
  final accommodationRefreshKey = GlobalKey<RefreshIndicatorState>();

  final counts = ValueNotifier(CountsData());
  final status = ValueNotifier<List<GuestGroup>>([]);
  final table = ValueNotifier<List<GuestGroup>>([]);
  final menu = ValueNotifier<List<GuestGroup>>([]);
  final relationship = ValueNotifier<List<GuestGroup>>([]);
  final accommodation = ValueNotifier<List<GuestGroup>>([]);

  void onUpdateCounter() => count.value = getGuestIds().length;

  void init() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final checks = {
        GuestTabs.status: status.value,
        GuestTabs.table: table.value,
        GuestTabs.menu: menu.value,
        GuestTabs.relationship: relationship.value,
        GuestTabs.accommodation: accommodation.value,
      };

      for (final entry in checks.entries.where((e) => e.value.isEmpty)) {
        getGuests(tab: entry.key);
      }
    });
  }

  void onRefresh() {
    statusRefreshKey.currentState?.show();
    tableRefreshKey.currentState?.show();
    menuRefreshKey.currentState?.show();
    relationRefreshKey.currentState?.show();
    accommodationRefreshKey.currentState?.show();
  }

  Future<void> onCreateGuest(BuildContext context) async {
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
      onRefresh();
    }
  }

  Future<void> getGuests({GuestTabs? tab, bool refresh = false}) async {
    if (refresh) {
      emit(const GuestsState.refresh());
    } else {
      emit(const GuestsState.loading());
    }

    final params = PaginationParams(
      groupBy: (tab ?? this.tab.value).toJson(),
      sortBy: filter.value.getSortBy(),
      sort: filter.value.getSort(),
      status: filter.value.status?.toJson(),
      age: filter.value.age,
      ageGroup: filter.value.ageGroup?.toJson(),
      gender: filter.value.gender?.toJson(),
      table: filter.value.table?.id,
      menu: filter.value.menu?.id,
      relationship: filter.value.relationship?.id,
      accommodation: filter.value.accommodation?.id,
      tag: filter.value.getTags(),
    );

    counts.value = await _getCountsUC.getGuestCounts();

    (await _getGuestsUC(params)).fold(
      (error) => emit(GuestsState.failed(error.message)),
      (response) {
        if (tab == GuestTabs.status) {
          _onUpdateStatus(response.data ?? []);
        } else if (tab == GuestTabs.table) {
          _onUpdateTable(response.data ?? []);
        } else if (tab == GuestTabs.menu) {
          _onUpdateMenu(response.data ?? []);
        } else if (tab == GuestTabs.relationship) {
          _onUpdateRelationship(response.data ?? []);
        } else if (tab == GuestTabs.accommodation) {
          _onUpdateAccommodation(response.data ?? []);
        }

        emit(GuestsState.success());
      },
    );
  }

  void _onUpdateStatus(List<GuestGroup> items) {
    if (filter.value.status == null) {
      final guestGroups = Status.values.map((status) {
        return GuestGroup(groupName: status.toJson());
      }).toList();

      status.value = guestGroups.map((defaultItem) {
        final item = items.firstWhere(
          (e) => e.groupName == defaultItem.groupName,
          orElse: () => defaultItem,
        );

        return item.groupName == defaultItem.groupName ? item : defaultItem;
      }).toList();
    } else {
      status.value = items;
    }
  }

  void _onUpdateTable(List<GuestGroup> items) {
    final guestTables = [
      GuestGroup(groupName: AllocationStatus.notAllocated.toJson()),
      GuestGroup(groupName: AllocationStatus.partiallyFilled.toJson()),
      GuestGroup(groupName: AllocationStatus.allocatedFully.toJson()),
    ];

    table.value = guestTables.map((defaultItem) {
      final item = items.firstWhere(
        (e) => e.groupName == defaultItem.groupName,
        orElse: () => defaultItem,
      );

      return item.groupName == defaultItem.groupName ? item : defaultItem;
    }).toList();
  }

  void _onUpdateMenu(List<GuestGroup> items) {
    final groupMenu = List<GuestGroup>.from(items, growable: true);

    groupMenu.sort((a, b) {
      final aIsEmpty = a.groupName.isEmpty;
      final bIsEmpty = b.groupName.isEmpty;

      if (aIsEmpty && !bIsEmpty) return 1;
      if (!aIsEmpty && bIsEmpty) return -1;

      return 0;
    });

    menu.value = groupMenu;
  }

  void _onUpdateRelationship(List<GuestGroup> items) {
    final groupRelationship = List<GuestGroup>.from(items, growable: true);

    groupRelationship.sort((a, b) {
      final aIsEmpty = a.groupName.isEmpty;
      final bIsEmpty = b.groupName.isEmpty;

      if (aIsEmpty && !bIsEmpty) return 1;
      if (!aIsEmpty && bIsEmpty) return -1;

      return 0;
    });

    relationship.value = groupRelationship;
  }

  void _onUpdateAccommodation(List<GuestGroup> items) {
    final groupAccommodation = [
      GuestGroup(groupName: AllocationStatus.notAllocated.toJson()),
      GuestGroup(groupName: AllocationStatus.partiallyFilled.toJson()),
      GuestGroup(groupName: AllocationStatus.allocatedFully.toJson()),
    ];

    accommodation.value = groupAccommodation.map((defaultItem) {
      final item = items.firstWhere(
        (e) => e.groupName == defaultItem.groupName,
        orElse: () => defaultItem,
      );

      return item.groupName == defaultItem.groupName ? item : defaultItem;
    }).toList();
  }

  void onClearSelection() {
    selection.value = false;

    this.status.value = this.status.value.map((e) {
      return e.toggleGuestSelection(false);
    }).toList();

    this.table.value = this.table.value.map((e) {
      return e.toggleTableSelection(false);
    }).toList();

    this.menu.value = this.menu.value.map((e) {
      return e.toggleGuestSelection(false);
    }).toList();

    this.relationship.value = this.relationship.value.map((e) {
      return e.toggleGuestSelection(false);
    }).toList();

    this.accommodation.value = this.accommodation.value.map((e) {
      return e.toggleAccommodationSelection(false);
    }).toList();

    onUpdateCounter();
  }

  List<String> getGuestIds() {
    if (tab.value == GuestTabs.status) {
      return status.value.expand((e) => e.getGuestSelectedIds()).toList();
    } else if (tab.value == GuestTabs.table) {
      return table.value.expand((e) => e.getTableGuestIds()).toList();
    } else if (tab.value == GuestTabs.menu) {
      return menu.value.expand((e) => e.getGuestSelectedIds()).toList();
    } else if (tab.value == GuestTabs.relationship) {
      return relationship.value.expand((e) => e.getGuestSelectedIds()).toList();
    } else if (tab.value == GuestTabs.accommodation) {
      return accommodation.value
          .expand((e) => e.getAccommodationGuestIds())
          .toList();
    }
    return [];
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
      onRefresh();
    }
  }

  Future<void> onMoveGuests(BuildContext context) async {
    final result = await showMoveGuestDialog(
      context,
      tab.value,
      getGuestIds().length,
    );
    if (result != null) {
      LoadingDialog(context).show();

      final params = MoveDeleteParams(
        guests: getGuestIds(),
        field: tab.value.toJson(),
        value: result,
      );

      (await _moveGuestsUC(params)).fold(
        (error) {
          error.message.showSnackBar();
          LoadingDialog(context).hide();
        },
        (response) {
          LoadingDialog(context).hide();
          MoveDeleteAlertManager.instance.close();
          onClearSelection();
          onRefresh();
        },
      );
    }
  }

  Future<void> onDeleteGuests(BuildContext context) async {
    final result = await showDeleteConfirmationDialog(
      context,
      message: context.strings.deleteGuestMessage,
    );

    if (result == true) {
      LoadingDialog(context).show();

      final params = MoveDeleteParams(guests: getGuestIds());

      (await _deleteGuestsUC(params)).fold(
        (error) {
          error.message.showSnackBar();
          LoadingDialog(context).hide();
        },
        (response) {
          LoadingDialog(context).hide();
          MoveDeleteAlertManager.instance.close();
          onClearSelection();
          onRefresh();
        },
      );
    }
  }

  Future<void> onExportGuests(BuildContext context, FileType fileType) async {
    LoadingDialog(context).show();

    final params = ExportParams(exportType: SegmentType.guest, type: fileType);

    (await _exportUC(params)).fold(
      (error) {
        error.message.showSnackBar();
        LoadingDialog(context).hide();
      },
      (response) async {
        LoadingDialog(context).hide();

        final result = await showDownloadAlert(
          context,
          filePath: response.filePath,
          fileName: response.getFileName(SegmentType.guest.name),
        );

        if (result?.isNotEmpty ?? false) {
          ShareHelper.instance.shareFile(
            context.strings.guestListExported,
            result ?? '',
          );
        }
      },
    );
  }

  Future<void> onResetGuests(BuildContext context) async {
    final result = await showResetConfirmationDialog(
      context,
      message: context.strings.resetGuestsMessage,
    );

    if (result == true) {
      LoadingDialog(context).show();

      (await _resetGuestsUC()).fold(
        (error) {
          error.message.showSnackBar();
          LoadingDialog(context).hide();
        },
        (response) async {
          response.message.showToast();

          await statusRefreshKey.currentState?.show();
          await tableRefreshKey.currentState?.show();
          await menuRefreshKey.currentState?.show();
          await relationRefreshKey.currentState?.show();
          await accommodationRefreshKey.currentState?.show();

          LoadingDialog(context).hide();
        },
      );
    }
  }
}

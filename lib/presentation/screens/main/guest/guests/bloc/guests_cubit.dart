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
  ) : super(const GuestsState.initial());

  final GetGuestsUC _getGuestsUC;
  final MoveGuestsUC _moveGuestsUC;
  final DeleteGuestsUC _deleteGuestsUC;
  final GetCountsUC _getCountsUC;
  final ExportUC _exportUC;

  final filter = ValueNotifier(GuestFilterData());
  final selection = ValueNotifier(false);
  final currentPage = ValueNotifier(0);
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

  final GlobalKey statusKey = GlobalKey();
  final manager = TutorialManager();
  final steps = List<TutorialData>.empty(growable: true);

  void initTutorials(BuildContext context) {
    steps.addAll([
      TutorialData(
        id: context.strings.status,
        key: GlobalKey(),
        title: context.strings.status,
        description: context.strings.tutorialGuestStatus,
      ),
      TutorialData(
        id: context.strings.table,
        key: GlobalKey(),
        title: context.strings.status,
        description: context.strings.tutorialGuestStatus,
      ),
      TutorialData(
        id: context.strings.menu,
        key: GlobalKey(),
        title: context.strings.status,
        description: context.strings.tutorialGuestStatus,
      ),
      TutorialData(
        id: context.strings.relationship,
        key: GlobalKey(),
        title: context.strings.status,
        description: context.strings.tutorialGuestStatus,
      ),
      TutorialData(
        id: context.strings.accommodation,
        key: GlobalKey(),
        title: context.strings.status,
        description: context.strings.tutorialGuestStatus,
      ),
    ]);

    manager.registerTutorial(context.strings.guestList, steps);
    manager.startTutorial(context.strings.guestList, context);
  }

  void onUpdateCounter() {
    count.value = getGuestIds().length;
  }

  void onRefresh() {
    statusRefreshKey.currentState?.show();
    tableRefreshKey.currentState?.show();
    menuRefreshKey.currentState?.show();
    relationRefreshKey.currentState?.show();
    accommodationRefreshKey.currentState?.show();
  }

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
      onRefresh();
    }
  }

  String getGroupName(int index) {
    const items = ['status', 'table', 'menu', 'relationship', 'accommodation'];
    return (index >= 0 && index < items.length) ? items[index] : '';
  }

  Future<void> getGuests({bool refresh = false}) async {
    final filters = [
      status.value,
      table.value,
      menu.value,
      relationship.value,
      accommodation.value,
    ];

    if (filters[currentPage.value].isNotEmpty && !refresh) return;

    if (refresh) {
      emit(const GuestsState.refresh());
    } else {
      emit(const GuestsState.loading());
    }

    final params = PaginationParams(
      groupBy: getGroupName(currentPage.value),
      sortBy: filter.value.getSortBy(),
      sort: filter.value.getSort(),
      age: Range(min: filter.value.minAge, max: filter.value.maxAge),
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
      (error) {
        emit(GuestsState.failed(error.message));
      },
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
      return GuestGroup(groupName: status.toJson());
    }).toList();

    status.value = guestGroups.map((defaultItem) {
      final item = items.firstWhere(
        (e) => e.groupName == defaultItem.groupName,
        orElse: () => defaultItem,
      );

      return item.groupName == defaultItem.groupName ? item : defaultItem;
    }).toList();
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
  }

  List<String> getGuestIds() {
    if (currentPage.value == 0) {
      return status.value.expand((e) => e.getGuestSelectedIds()).toList();
    } else if (currentPage.value == 1) {
      return table.value.expand((e) => e.getTableGuestIds()).toList();
    } else if (currentPage.value == 2) {
      return menu.value.expand((e) => e.getGuestSelectedIds()).toList();
    } else if (currentPage.value == 3) {
      return relationship.value.expand((e) => e.getGuestSelectedIds()).toList();
    } else if (currentPage.value == 4) {
      return accommodation.value.expand((e) => e.getAccommodationGuestIds()).toList();
    }
    return [];
  }

  Future<void> onMoveGuests(BuildContext context) async {
    final result = await showMoveGuestDialog(context, currentPage.value, getGuestIds().length);

    return;
    if (result != null) {
      LoadingDialog(context).show();

      final params = MoveDeleteParams(
        guests: getGuestIds(),
        field: getGroupName(currentPage.value),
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
        final fileName = response.getFileName(SegmentType.guest.name);
        final result = await showDownloadAlert(
          context,
          filePath: response.filePath,
          fileName: fileName,
        );
        if (result?.isNotEmpty ?? false) {
          showInformationDialog(
            context,
            title: context.strings.exportTitle,
            message: context.strings.exportMessage.format([fileName]),
          );
        }
      },
    );
  }
}

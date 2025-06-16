import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'create_guest_cubit.freezed.dart';
part 'create_guest_state.dart';

class CreateGuestCubit extends Cubit<CreateGuestState> {
  CreateGuestCubit(
    this._createGuestUC,
    this._updateGuestUC,
    this._deleteGuestUC,
    this._getGuestDetailsUC,
    this._deleteAttachmentUC,
  ) : super(const CreateGuestState.initial());

  final CreateGuestUC _createGuestUC;
  final UpdateGuestUC _updateGuestUC;
  final DeleteGuestUC _deleteGuestUC;
  final GetGuestUC _getGuestDetailsUC;
  final DeleteAttachmentUC _deleteAttachmentUC;

  final formKey = GlobalKey<FormState>();

  final guest = ValueNotifier<Guest?>(null);

  final firstname = TextEditingController();
  final lastname = TextEditingController();
  final status = ValueNotifier<Status?>(null);
  final details = ValueNotifier(false);
  final age = TextEditingController();
  final gender = ValueNotifier<Gender?>(null);
  final ageGroup = ValueNotifier<AgeGroup?>(null);
  final table = ValueNotifier<DropDown?>(null);
  final menu = ValueNotifier<DropDown?>(null);
  final event = ValueNotifier<DropDown?>(null);
  final relation = ValueNotifier<DropDown?>(null);
  final tags = ValueNotifier<List<DropDown>>([]);
  final companions = ValueNotifier<List<CompanionParams>>([]);
  final address = TextEditingController();
  final notes = TextEditingController();
  final accommodation = ValueNotifier<DropDown?>(null);
  final giftDetails = ValueNotifier(false);
  final giftDescription = TextEditingController();
  final giftValue = TextEditingController();
  final fields = ValueNotifier<List<DynamicFieldParams>>([]);
  final fieldControllers = List<TextEditingController>.empty(growable: true);
  final attachments = ValueNotifier<List<String>>([]);

  void init(BuildContext context) {
    firstname.text = context.getQueryParam(pFirstName);
    lastname.text = context.getQueryParam(pLastName);

    age.addListener(() {
      final age = int.tryParse(this.age.text.trim());

      if ((age ?? 0) > 0 && (age ?? 0) <= 2) {
        ageGroup.value = AgeGroup.baby;
      } else if ((age ?? 0) > 2 && (age ?? 0) <= 17) {
        ageGroup.value = AgeGroup.child;
      } else if ((age ?? 0) > 17) {
        ageGroup.value = AgeGroup.adult;
      } else {
        ageGroup.value = null;
      }
    });

    final id = context.getQueryParam(pId);
    if (id.isNotEmpty) {
      guest.value = Guest(id: id);
      _getGuestDetails(id);
    }
  }

  Future<void> _getGuestDetails(String id) async {
    emit(CreateGuestState.loading());
    (await _getGuestDetailsUC(id)).fold(
      (error) {
        error.message.showSnackBar();
        emit(CreateGuestState.failed());
      },
      (response) {
        guest.value = response.data;

        firstname.text = response.data?.firstName ?? '';
        lastname.text = response.data?.lastName ?? '';
        status.value = response.data?.status;
        age.text = response.data?.age.toString() ?? '';
        gender.value = response.data?.gender;
        ageGroup.value = response.data?.ageGroup;
        table.value = response.data?.table;
        menu.value = response.data?.menu;
        event.value = response.data?.event;
        tags.value = response.data?.tag ?? [];

        final companions = response.data?.companions.map((e) {
          return CompanionParams(
            id: e.id,
            firstName: e.firstName,
            lastName: e.lastName,
            status: e.status,
            age: e.age,
            gender: e.gender,
            ageGroup: e.ageGroup,
            table: e.table,
            menu: e.menu,
            event: e.event,
            tag: e.tag,
          );
        }).toList();

        this.companions.value = companions ?? [];

        relation.value = response.data?.relationship;
        address.text = response.data?.address ?? '';
        notes.text = response.data?.notes ?? '';
        accommodation.value = response.data?.accommodation;

        final fields = response.data?.dynamicField.map((e) {
          return DynamicFieldParams(id: e.id, key: e.key, value: e.value);
        }).toList();

        final controller = fields?.map((e) {
          return TextEditingController(text: e.value);
        }).toList();

        fieldControllers.addAll(controller ?? []);
        this.fields.value = fields ?? [];

        giftDescription.text = response.data?.gift?.description ?? '';
        giftValue.text = response.data?.gift?.value ?? '';

        this.attachments.value = response.data?.attachments ?? [];

        emit(CreateGuestState.success());
      },
    );
  }

  List<CompanionParams> _getGuestCompanions() {
    return this.companions.value.map((e) {
      final tags = (e.tag?.isNotEmpty ?? false) ? e.tag : null;

      logger.fine(e.id);

      return CompanionParams(
        id: e.id,
        firstName: e.firstName,
        lastName: e.lastName,
        status: e.status,
        age: e.age,
        gender: e.gender,
        ageGroup: e.ageGroup,
        table: e.table,
        menu: e.menu,
        event: e.event,
        tag: tags,
      );
    }).toList();
  }

  List<DynamicFieldParams>? _getDynamicFields() {
    final fields = this.fields.value
        .whereIndexed((index, item) {
          return fieldControllers[index].text.trim().isNotEmpty;
        })
        .mapIndexed((index, item) {
          return item.copyWith(value: fieldControllers[index].text.trim());
        })
        .toList();

    return fields.isNotEmpty ? fields : null;
  }

  GiftParams? _getGift() {
    if (giftDescription.text.trim().isEmpty || giftValue.text.trim().isEmpty) {
      return null;
    }
    return GiftParams(
      description: giftDescription.text.trim(),
      value: giftValue.text.trim(),
    );
  }

  List<String>? _getAttachments() {
    final items = attachments.value
        .where((e) => e.isLocalFile)
        .map((e) => e)
        .toList();

    return items.isNotEmpty ? items : null;
  }

  GuestParams _getGuestParams() {
    return GuestParams(
      mainGuest: CompanionParams(
        firstName: firstname.text.trim(),
        lastName: lastname.text.trim(),
        status: status.value,
        age: int.tryParse(age.text.trim()),
        gender: gender.value,
        ageGroup: ageGroup.value,
        table: table.value,
        menu: menu.value,
        event: event.value,
        tag: tags.value.isNotEmpty ? tags.value : null,
      ),
      companions: _getGuestCompanions(),
      relationship: relation.value?.id,
      address: address.text.trim(),
      notes: notes.text.trim(),
      accommodation: accommodation.value?.id,
      dynamicField: _getDynamicFields(),
      gift: _getGift(),
      attachments: _getAttachments(),
    );
  }

  Future<void> onCreateGuest(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      if (guest.value?.id.isNotEmpty ?? false) {
        emit(CreateGuestState.submit());
        final params = _getGuestParams().copyWith(id: guest.value?.id);

        logger.fine(params.toJson());

        (await _updateGuestUC(params)).fold(
          (error) {
            error.message.showSnackBar();
            emit(CreateGuestState.failed());
          },
          (response) {
            response.message.showToast();
            emit(CreateGuestState.success());
            context.pop(response.data);
          },
        );
      } else {
        emit(CreateGuestState.submit());
        (await _createGuestUC(_getGuestParams())).fold(
          (error) {
            error.message.showSnackBar();
            emit(CreateGuestState.failed());
          },
          (response) {
            response.message.showToast();
            emit(CreateGuestState.success());
            context.pop(response.data);
          },
        );
      }
    }
  }

  Future<void> onDeleteGuest(BuildContext context, String? id) async {
    final result = await showDeleteConfirmationDialog(
      context,
      message: context.strings.deleteGuestMessage,
    );

    if (result == true) {
      LoadingDialog(context).show();
      (await _deleteGuestUC(id ?? '')).fold(
        (error) => LoadingDialog(context).hide(),
        (response) {
          LoadingDialog(context).hide();
          final item = companions.value.firstWhereOrNull((e) => e.id == id);
          if (item != null && item.id == id) {
            companions.value = [...companions.value]..remove(item);
          } else if (id == guest.value?.id) {
            context.pop(guest.value);
          }
        },
      );
    }
  }

  Future<void> onDeleteAttachment(BuildContext context, String value) async {
    LoadingDialog(context).show();

    (await _deleteAttachmentUC(value)).fold(
      (error) => LoadingDialog(context).hide(),
      (response) {
        LoadingDialog(context).hide();
        final item = attachments.value.firstWhereOrNull((e) => e == value);
        if (item != null && item == value) {
          attachments.value = [...attachments.value]..remove(item);
        }
      },
    );
  }

  @override
  Future<void> close() {
    fields.dispose();
    return super.close();
  }
}

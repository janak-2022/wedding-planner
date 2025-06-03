import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'create_guest_cubit.freezed.dart';
part 'create_guest_state.dart';

class CreateGuestCubit extends Cubit<CreateGuestState> {
  CreateGuestCubit(this._createGuestUC)
    : super(const CreateGuestState.initial());

  final CreateGuestUC _createGuestUC;

  final formKey = GlobalKey<FormState>();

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
  }

  List<CompanionParams> _getGuestCompanions() {
    return this.companions.value.map((e) {
      final tags = (e.tag?.isNotEmpty ?? false) ? e.tag : null;

      return CompanionParams(
        firstName: e.firstName,
        lastName: e.lastName,
        status: e.status,
        age: e.age,
        gender: e.gender,
        ageGroup: e.ageGroup,
        table: e.table,
        menu: e.menu,
        event: e.event,
        // tag: tags,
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
    final items = attachments.value.map((e) => e).toList();
    return items.isNotEmpty ? items : null;
  }

  GuestParams _getGuest() {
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
      emit(CreateGuestState.loading());
      (await _createGuestUC(_getGuest())).fold(
        (error) {
          error.message.showSnackBar();
          emit(CreateGuestState.failed());
        },
        (response) {
          response.message.showToast();
          emit(CreateGuestState.success());
          context.pop(true);
        },
      );
    }
  }

  Future<void> onSelectImage(BuildContext context) async {
    final result = await showImagePick(context);

    if ([ImageType.camera, ImageType.gallery].contains(result)) {
      final file = await ImagePicker().pickImage(
        source: result == ImageType.gallery
            ? ImageSource.gallery
            : ImageSource.camera,
      );

      if (file != null) {
        attachments.value = [...attachments.value, file.path];
      }
    } else if (result == ImageType.files) {
      // File Picker
    }
  }

  @override
  Future<void> close() {
    fields.dispose();
    return super.close();
  }
}

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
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
  final companions = ValueNotifier<List<Companion>>([]);
  final address = TextEditingController();
  final notes = TextEditingController();
  final accommodation = ValueNotifier<DropDown?>(null);
  final giftDetails = ValueNotifier(false);
  final giftDescription = TextEditingController();
  final giftValue = TextEditingController();
  final fields = ValueNotifier<List<DynamicField>>([]);
  final fieldControllers = List<TextEditingController>.empty(growable: true);
  final attachments = ValueNotifier<List<XFile>>([]);

  List<Companion> _getGuestCompanions() {
    return this.companions.value.map((e) {
      final tags = (e.tag?.isNotEmpty ?? false) ? e.tag : null;

      return Companion(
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

  List<DynamicField>? _getDynamicFields() {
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

  Gift? _getGift() {
    if (giftDescription.text.trim().isEmpty || giftValue.text.trim().isEmpty) {
      return null;
    }
    return Gift(
      description: giftDescription.text.trim(),
      value: giftValue.text.trim(),
    );
  }

  Guest _getGuest() {
    return Guest(
      mainGuest: Companion(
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
        },
      );
    }
  }

  Future<void> onSelectImage(BuildContext context) async {
    final result = await showImagePick(context);

    if (result != ImageType.none) {
      final file = await ImagePicker().pickImage(
        source: result == ImageType.gallery
            ? ImageSource.gallery
            : ImageSource.camera,
      );

      if (file != null) {
        attachments.value = [...attachments.value, file];
      }
    }
  }

  @override
  Future<void> close() {
    fields.dispose();
    return super.close();
  }
}

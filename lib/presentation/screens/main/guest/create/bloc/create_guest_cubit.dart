import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'create_guest_cubit.freezed.dart';

part 'create_guest_state.dart';

class CreateGuestCubit extends Cubit<CreateGuestState> {
  CreateGuestCubit(this._createTableUC, this._updateTableUC)
    : super(const CreateGuestState.initial());

  final CreateTableUC _createTableUC;
  final UpdateTableUC _updateTableUC;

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
  final tags = ValueNotifier<DropDown?>(null);
  final companions = ValueNotifier<List<Companion>>([]);
  final address = TextEditingController();
  final notes = TextEditingController();
  final accommodation = ValueNotifier<DropDown?>(null);
  final giftDetails = ValueNotifier(false);
  final fields = ValueNotifier<List<DynamicField>>([]);
  final fieldControllers = List<TextEditingController>.empty(growable: true);

  Future<void> onCreateCompanion(BuildContext context) async {
    final result = await CreateCompanionRoutes().push<Companion>(context);
    if (result != null) {
      companions.value = [...companions.value, result];
    }
  }

  Future<void> onCreateGuest(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      'Create Guest'.showToast();
    }
  }

  @override
  Future<void> close() {
    fields.dispose();
    return super.close();
  }
}

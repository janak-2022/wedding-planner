import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'create_guest_cubit.freezed.dart';

part 'create_guest_state.dart';

class CreateGuestCubit extends Cubit<CreateGuestState> {
  CreateGuestCubit(this._createTableUC, this._updateTableUC)
    : super(const CreateGuestState.initial());

  final CreateTableUC _createTableUC;
  final UpdateTableUC _updateTableUC;

  final firstname = TextEditingController();
  final lastname = TextEditingController();
  final age = TextEditingController();
  final gender = ValueNotifier<String?>(null);

  final status = ValueNotifier<String?>(null);
  final guestDetails = ValueNotifier(false);
  final guestType = ValueNotifier<String?>(null);
  final table = ValueNotifier<DropDown?>(null);
  final menu = ValueNotifier<DropDown?>(null);
  final event = ValueNotifier<DropDown?>(null);
  final relation = ValueNotifier<DropDown?>(null);
  final tags = ValueNotifier<DropDown?>(null);
  final address = TextEditingController();
  final notes = TextEditingController();
  final accommodation = ValueNotifier<DropDown?>(null);
  final giftDetails = ValueNotifier(false);
}

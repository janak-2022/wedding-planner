import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'create_guest_cubit.freezed.dart';

part 'create_guest_state.dart';

class CreateGuestCubit extends Cubit<CreateGuestState> {
  CreateGuestCubit(this._createTableUC)
    : super(const CreateGuestState.initial());

  final CreateTableUC _createTableUC;

  final isLoading = ValueNotifier(false);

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

  Future<void> createTable(
    BuildContext context, {
    required String name,
    required String capacity,
  }) async {
    isLoading.value = true;

    final params = DropDownParams(name: name, capacity: int.tryParse(capacity));
    (await _createTableUC(params)).fold(
      (error) {
        return isLoading.value = false;
      },
      (response) {
        final cubit = context.read<DropDownCubit>();
        cubit.tables.value = [...cubit.tables.value, response.data!];
        isLoading.value = false;
        context.pop(response.data);
      },
    );
  }
}

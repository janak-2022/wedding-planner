import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'add_guest_cubit.freezed.dart';

part 'add_guest_state.dart';

class AddGuestCubit extends Cubit<AddGuestState> {
  AddGuestCubit() : super(const AddGuestState.initial());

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
